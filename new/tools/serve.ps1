<#
  Local preview for the TechSandhya static site. Needs only Windows PowerShell.
  Usage, from the project folder:
    powershell -ExecutionPolicy Bypass -File tools\serve.ps1
  Then open http://localhost:8737/ . Press Ctrl+C to stop.
  It mirrors deploy/nginx-techsandhya.conf: folder index pages, the old-URL redirects and the 404 page.
#>
param(
  [int]$Port = 8737,
  [string]$Root = (Join-Path $PSScriptRoot '..\site')
)
$ErrorActionPreference = 'Stop'
$Root = (Resolve-Path -LiteralPath $Root).Path.TrimEnd('\')

$types = @{
  '.html' = 'text/html; charset=utf-8'; '.css' = 'text/css; charset=utf-8'; '.js' = 'text/javascript; charset=utf-8'
  '.svg' = 'image/svg+xml'; '.png' = 'image/png'; '.jpg' = 'image/jpeg'; '.jpeg' = 'image/jpeg'; '.webp' = 'image/webp'
  '.ico' = 'image/x-icon'; '.xml' = 'application/xml; charset=utf-8'; '.txt' = 'text/plain; charset=utf-8'
}
# Same list as the nginx config: pages of the old site and where they now go.
$redirects = @{
  '/ecommerce-solutions'    = '/seller-enablement/'
  '/it-solutions'           = '/technology/'
  '/iso-consulting'         = '/'
  '/feet-on-street-agents'  = '/'
  '/banking-correspondents' = '/'
  '/contact-us'             = '/contact/'
}

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")
$listener.Start()
Write-Host "Serving $Root at http://localhost:$Port/  (Ctrl+C to stop)"
try {
  while ($listener.IsListening) {
    $ctx = $listener.GetContext()
    $req = $ctx.Request
    $res = $ctx.Response
    try {
      $path = [System.Uri]::UnescapeDataString($req.Url.AbsolutePath)
      $key = $path.TrimEnd('/')
      if ($redirects.ContainsKey($key)) {
        $res.StatusCode = 301
        $res.RedirectLocation = $redirects[$key]
      } else {
        $file = [System.IO.Path]::Combine($Root, ($path.TrimStart('/') -replace '/', '\'))
        $status = 200
        if (Test-Path -LiteralPath $file -PathType Container) {
          if (-not $path.EndsWith('/')) {
            $res.StatusCode = 301
            $res.RedirectLocation = $path + '/'
            $file = $null
          } else {
            $file = Join-Path $file 'index.html'
          }
        }
        if ($file) {
          $full = [System.IO.Path]::GetFullPath($file)
          $inside = $full.StartsWith($Root + '\', [System.StringComparison]::OrdinalIgnoreCase)
          if (-not $inside -or -not (Test-Path -LiteralPath $full -PathType Leaf)) {
            $full = Join-Path $Root '404.html'
            $status = 404
          }
          $bytes = [System.IO.File]::ReadAllBytes($full)
          $ext = [System.IO.Path]::GetExtension($full).ToLowerInvariant()
          $res.StatusCode = $status
          $res.ContentType = $(if ($types.ContainsKey($ext)) { $types[$ext] } else { 'application/octet-stream' })
          $res.AddHeader('Cache-Control', 'no-cache')
          $res.ContentLength64 = $bytes.Length
          if ($req.HttpMethod -ne 'HEAD') { $res.OutputStream.Write($bytes, 0, $bytes.Length) }
        }
      }
      Write-Host ('{0} {1}' -f $res.StatusCode, $path)
    } catch {
      Write-Host "Error on $($req.Url): $_"
      try { $res.StatusCode = 500 } catch {}
    } finally {
      try { $res.Close() } catch {}
    }
  }
} finally {
  $listener.Stop()
}
