<template>
  <header class="global-header" :class="{ 'navbar-hidden': !isNavbarVisible }">
    <div class="container">
      <div class="header-grid">
        <!-- Left: Logo + Brand -->
        <div class="header-left">
          <div class="logo">
            <img src="../assets/logo.png" alt="TechSandhya Logo" />
          </div>
          <div class="brand-name">
            <span class="tech">Tech</span><span class="sandhya">Sandhya</span>
          </div>
        </div>

        <!-- Right: Navigation -->
        <nav class="header-right nav-menu">
          <ul class="nav-list">
            <li><router-link to="/" class="nav-link">Home</router-link></li>
            
            <!-- Services Dropdown -->
            <li class="dropdown">
              <a href="#" class="nav-link dropdown-toggle" @click.prevent="toggleServices">
                Services <span class="dropdown-arrow">▼</span>
              </a>
              <ul class="dropdown-menu" :class="{ 'show': isServicesOpen }">
                <li><router-link to="/ecommerce-solutions" class="dropdown-link" @click="closeServices">E-Commerce Solutions</router-link></li>
                <li><router-link to="/it-solutions" class="dropdown-link" @click="closeServices">IT Solutions</router-link></li>
                <li><router-link to="/iso-consulting" class="dropdown-link" @click="closeServices">ISO Consulting</router-link></li>
                <li><router-link to="/feet-on-street-agents" class="dropdown-link" @click="closeServices">Feet on Street Agents</router-link></li>
                <li><router-link to="/banking-correspondents" class="dropdown-link" @click="closeServices">Banking Correspondents</router-link></li>
              </ul>
            </li>
            
            <li><button class="nav-link why-us-btn" @click="scrollToWhyUs">Why Us</button></li>
            <li><router-link to="/contact-us" class="cta-button">Get in Touch</router-link></li>
          </ul>
        </nav>
      </div>

      <!-- Mobile Menu Toggle -->
      <button class="mobile-menu-toggle" @click="toggleMobileMenu">
        <span></span>
        <span></span>
        <span></span>
      </button>

      <!-- Mobile Navigation -->
      <div class="mobile-nav" :class="{ 'active': isMobileMenuOpen }">
        <ul class="mobile-nav-list">
          <li><router-link to="/" class="mobile-nav-link" @click="closeMobileMenu">Home</router-link></li>
          <li><router-link to="/ecommerce-solutions" class="mobile-nav-link" @click="closeMobileMenu">E-Commerce Solutions</router-link></li>
          <li><router-link to="/it-solutions" class="mobile-nav-link" @click="closeMobileMenu">IT Solutions</router-link></li>
          <li><router-link to="/iso-consulting" class="mobile-nav-link" @click="closeMobileMenu">ISO Consulting</router-link></li>
          <li><router-link to="/feet-on-street-agents" class="mobile-nav-link" @click="closeMobileMenu">Feet on Street Agents</router-link></li>
          <li><router-link to="/banking-correspondents" class="mobile-nav-link" @click="closeMobileMenu">Banking Correspondents</router-link></li>
          <li><button class="mobile-nav-link why-us-btn" @click="scrollToWhyUs">Why Us</button></li>
          <li><router-link to="/contact-us" class="mobile-nav-link" @click="closeMobileMenu">Get in Touch</router-link></li>
        </ul>
      </div>
    </div>
  </header>
</template>

<script>
export default {
  name: 'GlobalHeader',
  data() {
    return {
      isMobileMenuOpen: false,
      isServicesOpen: false,
      isNavbarVisible: true,
      lastScrollTop: 0
    }
  },
  methods: {
    toggleMobileMenu() {
      this.isMobileMenuOpen = !this.isMobileMenuOpen
    },
    closeMobileMenu() {
      this.isMobileMenuOpen = false
    },
    toggleServices() {
      this.isServicesOpen = !this.isServicesOpen
    },
    closeServices() {
      this.isServicesOpen = false
    },
    scrollToWhyUs() {
      // Check if we're on the homepage
      const whyUsSection = document.querySelector('.why-choose-section')
      if (whyUsSection) {
        // We're on homepage, scroll to the section
        whyUsSection.scrollIntoView({ behavior: 'smooth' })
      } else {
        // We're on a service page, redirect to homepage and scroll to Why Us section
        this.$router.push('/').then(() => {
          // Wait for the page to load, then scroll to the section
          this.$nextTick(() => {
            setTimeout(() => {
              const whyUsSection = document.querySelector('.why-choose-section')
              if (whyUsSection) {
                whyUsSection.scrollIntoView({ behavior: 'smooth' })
              }
            }, 100)
          })
        })
      }
    },
    handleScroll() {
      const currentScrollTop = window.pageYOffset || document.documentElement.scrollTop
      
      // Show navbar when scrolling up, hide when scrolling down
      if (currentScrollTop > this.lastScrollTop && currentScrollTop > 100) {
        // Scrolling down and past 100px - hide navbar
        this.isNavbarVisible = false
      } else if (currentScrollTop < this.lastScrollTop) {
        // Scrolling up - show navbar
        this.isNavbarVisible = true
      }
      
      this.lastScrollTop = currentScrollTop
    }
  },
  mounted() {
    // Close dropdown when clicking outside
    document.addEventListener('click', (e) => {
      if (!e.target.closest('.dropdown')) {
        this.isServicesOpen = false
      }
    })
    
    // Add scroll event listener for navbar hide/show
    window.addEventListener('scroll', this.handleScroll, { passive: true })
  },
  
  beforeUnmount() {
    // Remove scroll event listener
    window.removeEventListener('scroll', this.handleScroll)
  }
}
</script>

<style scoped>
.global-header {
  background-color: #547FAB;
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: 1000;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  transform: translateY(0);
  transition: transform 0.4s cubic-bezier(0.4, 0, 0.2, 1);
}

.global-header.navbar-hidden {
  transform: translateY(-100%);
}

/* Remove all default padding/margin from container and header */
.global-header, .global-header .container {
  width: 100%;
  padding: 0;
  margin: 0;
}

/* 2 column grid */
.header-grid {
  display: grid;
  grid-template-columns: auto 1fr;
  align-items: center;
  width: 100%;
  min-width: 0;
  padding: 15px 24px;
}

/* Left column: logo + brand */
.header-left {
  display: flex;
  align-items: center;
  gap: 8px;
  justify-self: start;
}

/* Brand styling */
.logo {
  width: 40px;
  height: 40px;
  flex-shrink: 0;
}

.logo img {
  height: 40px;
  width: 100%;
  display: block;
  object-fit: contain;
}

.brand-name {
  font-size: 1.5rem;
  font-weight: bold;
  margin-left: 8px;
  line-height: 1;
}

.tech {
  color: white;
}

.sandhya {
  color: #FF8C00; /* Orange color */
}

/* Right column: Navigation */
.header-right {
  justify-self: end;
  width: 100%;
}

.nav-menu .nav-list {
  display: flex;
  gap: 24px;
  flex-wrap: nowrap;
  justify-content: flex-end;
  margin: 0;
  padding: 0;
  list-style: none;
  width: 100%;
  align-items: center;
}

.nav-list li {
  margin: 0;
  position: relative;
}

.nav-link {
  color: white;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 6px;
  font-weight: 500;
  transition: all 0.3s ease;
  white-space: nowrap;
  display: block;
}

.nav-link:hover {
  background-color: rgba(255, 255, 255, 0.1);
  transform: translateY(-1px);
}

.nav-link.router-link-active {
  background-color: rgba(255, 255, 255, 0.2);
  font-weight: 600;
}

/* Dropdown Styles */
.dropdown {
  position: relative;
}

.dropdown-toggle {
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 5px;
}

.dropdown-arrow {
  font-size: 0.8rem;
  transition: transform 0.3s ease;
}

.dropdown.show .dropdown-arrow {
  transform: rotate(180deg);
}

.dropdown-menu {
  position: absolute;
  top: 100%;
  right: 0;
  background: white;
  border-radius: 8px;
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
  min-width: 220px;
  opacity: 0;
  visibility: hidden;
  transform: translateY(-10px);
  transition: all 0.3s ease;
  z-index: 1001;
  margin-top: 8px;
  list-style: none;
  padding: 0;
  margin: 0;
}

.dropdown-menu.show {
  opacity: 1;
  visibility: visible;
  transform: translateY(0);
}

.dropdown-menu::before {
  content: '';
  position: absolute;
  top: -8px;
  right: 20px;
  width: 0;
  height: 0;
  border-left: 8px solid transparent;
  border-right: 8px solid transparent;
  border-bottom: 8px solid white;
}

.dropdown-link {
  color: #2c3e50;
  padding: 12px 20px;
  display: block;
  border-bottom: 1px solid #f1f3f4;
  transition: all 0.3s ease;
  font-weight: 500;
  text-decoration: none;
}

.dropdown-link:last-child {
  border-bottom: none;
}

.dropdown-link:hover {
  background-color: #f8f9fa;
  color: #547FAB;
  transform: none;
}

/* Why Us Button */
.why-us-btn {
  background: none;
  color: white;
  border: none;
  padding: 0;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  white-space: nowrap;
  font-size: 1rem;
  font-family: inherit;
  text-decoration: none;
}

.why-us-btn:hover {
  color: rgba(255, 255, 255, 0.8);
  transform: none;
}

/* CTA Button */
.cta-button {
  background: rgba(255, 255, 255, 0.1);
  color: white;
  border: 2px solid white;
  padding: 8px 16px;
  border-radius: 6px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  white-space: nowrap;
  font-size: 1rem;
  font-family: inherit;
  text-decoration: none;
  display: inline-block;
}

.cta-button:hover {
  background: white;
  color: #547FAB;
  transform: translateY(-1px);
}

.cta-button.router-link-active {
  background: rgba(255, 255, 255, 0.2);
}

/* Mobile Menu Toggle */
.mobile-menu-toggle {
  display: none;
  flex-direction: column;
  background: none;
  border: none;
  cursor: pointer;
  padding: 5px;
  position: absolute;
  top: 15px;
  right: 24px;
}

.mobile-menu-toggle span {
  width: 25px;
  height: 3px;
  background: white;
  margin: 3px 0;
  transition: 0.3s;
  border-radius: 2px;
}

/* Mobile Navigation */
.mobile-nav {
  display: none;
  background: #547FAB;
  padding: 20px 24px;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
}

.mobile-nav.active {
  display: block;
}

.mobile-nav-list {
  list-style: none;
  margin: 0;
  padding: 0;
}

.mobile-nav-link {
  display: block;
  color: white;
  text-decoration: none;
  padding: 15px 0;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  transition: background-color 0.3s ease;
}

.mobile-nav-link:hover {
  background-color: rgba(255, 255, 255, 0.1);
}

/* Remove unwanted padding on header, container, grid */
.global-header, .global-header .container, .header-grid {
  box-sizing: border-box;
}

/* Responsive Design */
@media (max-width: 900px) {
  .header-right {
    display: none;
  }
  
  .mobile-menu-toggle {
    display: flex;
  }
  
  .header-grid {
    padding: 15px 24px 15px 24px;
  }
  
  /* Mobile: Always stick navbar to top */
  .global-header {
    position: fixed !important;
    top: 0 !important;
    left: 0 !important;
    right: 0 !important;
    z-index: 1000 !important;
    margin-bottom: 30px;
  }
}

@media (max-width: 480px) {
  .header-grid {
    padding: 15px 16px;
  }
  
  .mobile-menu-toggle {
    right: 16px;
  }
  
  .mobile-nav {
    padding: 20px 16px;
  }
  
  .brand-name {
    font-size: 1.3rem;
  }
  
  .logo {
    width: 35px;
    height: 35px;
  }
}
</style>

