# techsandhya.com, new site (draft, December 2026)

Static site for TechSandhya with two lines of work: **Seller Enablement (Khulega Online)** and **Technology Services**. ISO consulting, Feet on Street agents and Banking Correspondents are removed. Their old addresses redirect.

Plain HTML and CSS. There's no build step, no framework and no `node_modules`, so it is safe to keep in this shared drive.

```
site/                     upload the CONTENTS of this folder to the web server
  index.html              Home
  seller-enablement/      Khulega Online: full service list, how a programme runs, ways to work, pricing, results
  technology/             Technology Services: programme platform and modules, commerce and ONDC, builds, ways to work
  impact/                 Case studies and stores (Seller Enablement links to #bonda-beadworks, #afarm, #bhudhar-agro)
  about/  contact/        About, contact (form hands off to WhatsApp or email)
  privacy-policy/  terms-and-conditions/
  404.html  robots.txt  sitemap.xml  favicon.ico
  assets/css/site.css     all styles
  assets/js/site.js       mobile menu, footer year, home page carousels and service lists, section links,
                          pictures and full service lists (Seller Enablement, Technology), contact form hand-off
  assets/img/             logo, screenshots, icons, og-image.png (link preview image)
deploy/nginx-techsandhya.conf   server block: redirects, real 404s, caching
tools/serve.ps1           local preview server (Windows PowerShell only)
tools/make-images.ps1     makes the icons and og-image.png from the logo
design/                   design previews (not uploaded)
```

## Logo and colours

`site/assets/img/logo-techsandhya.png` is an unchanged copy of the official logo, `Working Folder\Diagrams\TechSandhya11.png`.

The colours are taken from the logo:

| Colour | Hex | Used for |
|---|---|---|
| Navy (logo background) | `#023047` | header, footer, page tops |
| Orange ("Tech") | `#fb8500` | buttons and highlights on navy |
| Sky blue (glow of the "ai" button) | `#8ecae6` | accents on navy |
| Blue ("ai" button) | `#1f6fae` | links and icons on white |

The header and footer use exactly the logo's navy, so the logo has no visible edge. On white backgrounds, orange text is the darker `#a65600`, because `#fb8500` is too light to read there.

The icons are the logo's hand on navy, cut out by `tools/make-images.ps1`. If the logo changes:

1. Replace `logo-techsandhya.png` with the new logo.
2. Run `powershell -ExecutionPolicy Bypass -File tools\make-images.ps1`.

## Preview on this PC

```powershell
powershell -ExecutionPolicy Bypass -File tools\serve.ps1
```

Then open http://localhost:8737/ . The preview also runs the old-URL redirects and the 404 page.

## Publish

1. Upload the contents of `site/` to the server folder that `root` points to in `deploy/nginx-techsandhya.conf`.
2. Merge that config into the techsandhya.com server block, keeping your existing `listen`, `server_name` and certificate lines.
3. Run `sudo nginx -t`, then `sudo systemctl reload nginx`.
4. Check:
   - `/iso-consulting` lands on the home page.
   - `/ecommerce-solutions` lands on `/seller-enablement/`.
   - `/anything-else` shows the 404 page with status 404.
   - Sharing the home page link on WhatsApp shows the preview image.
5. In Google Search Console, submit `https://techsandhya.com/sitemap.xml`.

After editing `site.css` or `site.js`, raise the `?v=` number wherever the pages load them (it is `?v=8` now, so the next change makes it `?v=9`), so browsers fetch the new file.

## To fill in or confirm before launch

- [ ] **Team** (About page): photos, names, roles, LinkedIn links.
- [ ] **LLPIN** (About page, Company details).
- [ ] **Names and logos you may publish:**
  - Collective Good Foundation
  - AFARM
  - Amakund Producer Company
  - Bhudhar Agro FPO
  - Rise Against Hunger India
- [ ] **Figures,** marked "as of November 2026": 20,000+ ONDC sellers, 100+ marketplace sellers. Use the same numbers on khulega.online.
- [ ] **Bonda Beadworks programme:** the Impact page assumes the 2025–26 Odisha tribal artisan programme in the partner deck is the Amakund programme.
- [ ] **"We run" vs "we built":** the Technology page says you *run* the Unified Seller Console and the milega.online stores. Change it to "built" if you built them in-house.
- [ ] **Published prices:** the Seller Enablement page shows workshop rates and the Start/Run/Grow examples from rate card v1.3. Remove the workshop table if you would rather quote rates privately.
- [ ] **Own stores** are "priced on request": the rate card has no line for a milega.online store yet.
- [ ] **Home page service lists:**
  - "By service" follows service catalogue v1.3 (Seller Enablement) and `Technology Services.xlsx` (Technology), without prices or codes.
  - Seller Enablement "By programme": the programmes come from the "Who we serve" list in the Digital Commerce Empowerment Program note, but the services listed under each are my choice. Check them, especially Youth livelihood, Small trader and Inclusion.
  - Technology "By programme": partner and programme names are generalised. Name a partner only with their permission.
- [ ] **Seller Enablement and Technology pages** (new layout, 14 December 2026):
  - The one-line description under each of the 93 services, and its billing tag (from the billing frequency in catalogue v1.3).
  - Seller Enablement "By programme": the service group each listed service links to.
  - Technology: the six sectors in "By programme", the five stages and the short module names in them, and the 12th module, "Programme MIS and funder dashboards", which I added.
  - The Technology heading, intro and page title.
  - "About 20 weeks" and the four steps under "How it runs", taken from the concept note and the offering document.
  - The workshop rates table now says "Condensed workshop" (it said "Semi-comprehensive"), to match the service list.
- [ ] **Technology page wording:**
  - "Fixed-scope project" is an engagement option I added; the CGF quote only had monthly and hourly. Remove it if you don't offer it.
  - Keep the "reduced rates for social-impact programmes" line only if it's still your policy.
- [ ] **Legal pages** are carried over from the current site, with only the services list and the site facts (no cookies or analytics; the form hands off to WhatsApp or email) updated. Have them reviewed, then set the date. The old terms said your names and logos are "registered trademarks"; that wording is removed. Put it back only if they are registered.
- [ ] **Workshop photos:** none are used yet. Add photos from your workshops once participants have agreed to website use.
- [ ] **Response times:** these promises are my wording, not from your documents. Keep them only if you can meet them.
  - "We usually reply within 24 hours" (Contact and Technology pages).
  - "A one-page plan and a quotation within five working days" (Seller Enablement page).
- [ ] **Analytics:** none yet. If you add them, update the privacy policy first.
