# TechSandhya Website

A modern, responsive website for Sandhya Technology Solutions and Operations LLP built with Vue 3, Vite, and Vue Router.

## Features

- **Responsive Design**: Mobile-first approach with modern CSS Grid and Flexbox
- **SEO Optimized**: Meta tags, semantic HTML, and proper page titles
- **Global Components**: Reusable header, footer, and contact form
- **Service Pages**: Comprehensive information about all company services
- **Contact Form**: Integrated contact form with form validation
- **Modern UI**: Clean, professional design with brand colors (#547FAB)

## Services Covered

1. **E-Commerce Solutions** - ONDC integration, multi-vendor platforms
2. **IT Solutions** - Custom development, cloud infrastructure, cybersecurity
3. **ISO Consulting** - End-to-end ISO certification support
4. **Feet on Street Agents** - Social welfare enablement
5. **Banking Correspondents** - Financial inclusion services

## Tech Stack

- **Frontend**: Vue 3 with Composition API
- **Build Tool**: Vite
- **Router**: Vue Router 4
- **Styling**: CSS3 with Grid/Flexbox
- **Icons**: Emoji icons and image assets

## Project Structure

```
src/
├── components/
│   ├── GlobalHeader.vue      # Navigation header
│   ├── GlobalFooter.vue      # Footer with links
│   └── GetInTouchForm.vue    # Contact form component
├── views/
│   ├── HomePage.vue          # Landing page
│   ├── EcommerceSolutions.vue
│   ├── ITSolutions.vue
│   ├── ISOConsulting.vue
│   ├── FeetOnStreetAgents.vue
│   ├── BankingCorrespondents.vue
│   ├── PrivacyPolicy.vue
│   ├── TermsAndConditions.vue
│   └── ContactUs.vue
├── router/
│   └── index.js             # Route configuration
├── assets/                  # Images and static files
├── App.vue                  # Main app component
└── main.js                  # App entry point
```

## Setup Instructions

1. **Install Dependencies**
   ```bash
   npm install
   ```

2. **Add Images to Assets**
   - Place your logo as `src/assets/logo.png`
   - Add service-specific images for each page
   - Recommended image sizes: 60x60px for icons, 800x600px for hero images

3. **Run Development Server**
   ```bash
   npm run dev
   ```

4. **Build for Production**
   ```bash
   npm run build
   ```

5. **Preview Production Build**
   ```bash
   npm run preview
   ```

## Customization

### Colors
- Primary Brand Color: `#547FAB`
- Secondary Color: `#456789`
- Text Colors: `#333`, `#666`, `#555`
- Background: `#f8f9fa`

### Images
The website expects the following images in the `src/assets/` folder:
- `logo.png` - Company logo
- `hero-image.jpg` - Homepage hero image
- Service-specific images for each page

### Content
Update the content in each Vue component to match your company's specific information, contact details, and service descriptions.

## Browser Support

- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)
- Mobile browsers (iOS Safari, Chrome Mobile)

## Performance Features

- Lazy-loaded routes
- Optimized images
- CSS Grid for responsive layouts
- Minimal JavaScript bundle
- SEO-friendly meta tags

## Contact

For support or customization requests, contact:
- Email: admin@techsandhya.com
- Website: www.techsandhya.com

---

Built with ❤️ for Sandhya Technology Solutions and Operations LLP

