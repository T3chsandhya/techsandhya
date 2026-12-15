<#
  Makes the site icons and the social share image (og-image.png) from the TechSandhya logo,
  with Windows PowerShell's System.Drawing. Run it again if the logo changes:
    powershell -ExecutionPolicy Bypass -File tools\make-images.ps1

  Source: site\assets\img\logo-techsandhya.png, an unchanged copy of the official logo
  (Working Folder\Diagrams\TechSandhya11.png): the robot hand and "TechSandhya" on navy #023047.
  Icons use the hand from that logo, cut at the gap before the "T", on the same navy.
#>
param([string]$Site = (Join-Path $PSScriptRoot '..\site'))
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$Site = (Resolve-Path -LiteralPath $Site).Path
$img = Join-Path $Site 'assets\img'
$logoPath = Join-Path $img 'logo-techsandhya.png'
$navy = [System.Drawing.ColorTranslator]::FromHtml('#023047')

function Test-Ink($p) { ([math]::Abs($p.R - 2) + [math]::Abs($p.G - 48) + [math]::Abs($p.B - 71)) -gt 60 }

# ---- Find the hand: everything left of the first column that has orange "Tech" pixels ----
$bmp = New-Object System.Drawing.Bitmap $logoPath
$firstOrange = $bmp.Width
for ($x = 100; $x -lt $bmp.Width -and $firstOrange -eq $bmp.Width; $x++) {
  for ($y = 0; $y -lt $bmp.Height; $y++) { $p = $bmp.GetPixel($x, $y); if ($p.R -gt 200 -and $p.G -lt 170 -and $p.B -lt 80) { $firstOrange = $x; break } }
}
$cut = $firstOrange - 1
$minX = $bmp.Width; $minY = $bmp.Height; $maxX = 0; $maxY = 0
for ($y = 0; $y -lt $bmp.Height; $y++) { for ($x = 0; $x -lt $cut; $x++) {
  if (Test-Ink $bmp.GetPixel($x, $y)) { if ($x -lt $minX) { $minX = $x }; if ($x -gt $maxX) { $maxX = $x }; if ($y -lt $minY) { $minY = $y }; if ($y -gt $maxY) { $maxY = $y } }
}}
$bmp.Dispose()
"hand: x $minX..$maxX, y $minY..$maxY (wordmark starts at x=$firstOrange)"
$logo = [System.Drawing.Image]::FromFile($logoPath)

# Square icon: the hand centred on navy. $margin is how much room to leave around it (1.0 = none).
function New-HandIcon([int]$size, [double]$margin) {
  $handW = $maxX - $minX + 1; $handH = $maxY - $minY + 1
  $scale = $size / ([math]::Max($handW, $handH) * $margin)
  $bmp = New-Object System.Drawing.Bitmap $size, $size
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.Clear($navy)
  # Copy only the strip left of the wordmark, so no part of the "T" can appear.
  $srcRect = New-Object System.Drawing.Rectangle 0, 0, $cut, $logo.Height
  $cx = ($minX + $maxX + 1) / 2.0; $cy = ($minY + $maxY + 1) / 2.0
  $dest = New-Object System.Drawing.RectangleF ([single]($size / 2 - $cx * $scale)), ([single]($size / 2 - $cy * $scale)), ([single]($cut * $scale)), ([single]($logo.Height * $scale))
  $g.DrawImage($logo, $dest, $srcRect, [System.Drawing.GraphicsUnit]::Pixel)
  $g.Dispose()
  return ,$bmp
}
function Save-Png($bmp, [string]$path) { $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose(); "wrote $(Split-Path $path -Leaf)" }

Save-Png (New-HandIcon 32 1.04) (Join-Path $img 'favicon-32.png')
Save-Png (New-HandIcon 180 1.28) (Join-Path $img 'apple-touch-icon.png')   # extra room: iPhones round the corners

# favicon.ico at the site root (browsers ask for /favicon.ico on their own): PNG images at 16, 32 and 48 px.
$sizes = 16, 32, 48
$pngs = foreach ($s in $sizes) {
  $b = New-HandIcon $s 1.04
  $ms = New-Object System.IO.MemoryStream
  $b.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png); $b.Dispose()
  ,$ms.ToArray()
}
$ico = New-Object System.IO.MemoryStream
$w = New-Object System.IO.BinaryWriter $ico
$w.Write([uint16]0); $w.Write([uint16]1); $w.Write([uint16]$sizes.Count)
$offset = 6 + 16 * $sizes.Count
for ($i = 0; $i -lt $sizes.Count; $i++) {
  $w.Write([byte]$sizes[$i]); $w.Write([byte]$sizes[$i]); $w.Write([byte]0); $w.Write([byte]0)
  $w.Write([uint16]1); $w.Write([uint16]32)
  $w.Write([uint32]$pngs[$i].Length); $w.Write([uint32]$offset)
  $offset += $pngs[$i].Length
}
foreach ($p in $pngs) { $w.Write($p) }
$w.Flush()
[System.IO.File]::WriteAllBytes((Join-Path $Site 'favicon.ico'), $ico.ToArray())
$w.Dispose()
'wrote favicon.ico (site root)'

# ---- Social share image, 1200 x 630: the logo, the tagline and the three addresses on the logo's navy ----
$W = 1200; $H = 630
$bmp = New-Object System.Drawing.Bitmap $W, $H
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$g.Clear($navy)
# Blue glow in the lower right, like the glow around the logo's "ai" button. Kept away from the logo,
# whose own background is flat navy.
$glow = New-Object System.Drawing.Drawing2D.GraphicsPath
$glow.AddEllipse(700, 330, 760, 560)
$glowBrush = New-Object System.Drawing.Drawing2D.PathGradientBrush($glow)
$glowBrush.CenterColor = [System.Drawing.Color]::FromArgb(110, 33, 158, 188)
$glowBrush.SurroundColors = [System.Drawing.Color[]]@([System.Drawing.Color]::FromArgb(0, 33, 158, 188))
$g.FillPath($glowBrush, $glow)

$logoW = 520; $logoH = [int]($logo.Height * $logoW / $logo.Width)
$g.DrawImage($logo, 64, 56, $logoW, $logoH)

$sf = [System.Drawing.StringFormat]::GenericTypographic.Clone()
$sf.FormatFlags = $sf.FormatFlags -bor [System.Drawing.StringFormatFlags]::MeasureTrailingSpaces   # keep the spaces around separators
function Draw-Segments($g, $segments, $font, [single]$x, [single]$y) {
  foreach ($seg in $segments) {
    $g.DrawString($seg[0], $font, $seg[1], $x, $y, $sf)
    $x += $g.MeasureString($seg[0], $font, [System.Drawing.PointF]::Empty, $sf).Width
  }
}
$white = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::White)
$soft = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(220, 255, 255, 255))
$orange = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml('#fb8500'))
$sky = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml('#8ecae6'))

$fTag = New-Object System.Drawing.Font('Segoe UI', 64, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
Draw-Segments $g @(@('Jab shop.', $white), @('khulega', $orange), @('.online,', $white)) $fTag 76 258
Draw-Segments $g @(@('tab sab.', $white), @('milega', $sky), @('.online', $white)) $fTag 76 340
$fSub = New-Object System.Drawing.Font('Segoe UI', 31, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
$g.DrawString("Seller enablement and technology for India's producers", $fSub, $soft, 78, 462, $sf)
$fUrl = New-Object System.Drawing.Font('Segoe UI Semibold', 27, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
$dot = [char]0x00B7   # written as a code so the script stays plain ASCII for Windows PowerShell
Draw-Segments $g @(@('techsandhya.com', $white), @("  $dot  ", $soft), @('khulega.online', $orange), @("  $dot  ", $soft), @('milega.online', $sky)) $fUrl 78 540

$g.Dispose()
Save-Png $bmp (Join-Path $img 'og-image.png')
$logo.Dispose()
