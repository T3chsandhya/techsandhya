<template>
  <div class="home-page">
    <!-- Hero Section -->
    <section class="hero">
      <div class="container">
                 <div class="hero-content">
           <h1>Sandhya Technology Solutions and Operations LLP</h1>
           <p>Your trusted partner in delivering comprehensive solutions across multiple domains. Our expertise spans across eCommerce solutions, IT solutions, ISO consulting, social welfare enablement, and financial services.</p>
           <p>With a strong commitment to innovation, efficiency, and impact, we bridge the gap between businesses, technology, and social development.</p>
           <router-link to="/contact-us" class="btn hero-btn">Get Started Today</router-link>
         </div>
                   <div class="hero-slider">
            <div class="slide active" @mouseenter="activateSlide(0)" @mouseleave="deactivateSlide(0)">
              <img src="../assets/e_commerce_solutions.png" alt="E-Commerce Solutions" />
              <div class="slide-overlay">
                <h3>E-Commerce Solutions</h3>
                <p>Comprehensive eCommerce solutions for businesses looking to establish or scale their online presence. Turnkey ONDC Seller Solutions with multi-tenant infrastructure.</p>
                <router-link to="/ecommerce-solutions" class="slide-btn">Learn More</router-link>
              </div>
            </div>
            
            <div class="slide" @mouseenter="activateSlide(1)" @mouseleave="deactivateSlide(1)">
              <img src="../assets/it_solutions.png" alt="IT Solutions" />
              <div class="slide-overlay">
                <h3>IT Solutions</h3>
                <p>Cutting-edge IT solutions tailored to your business needs. Custom software development, cloud infrastructure, and cybersecurity compliance.</p>
                <router-link to="/it-solutions" class="slide-btn">Learn More</router-link>
              </div>
            </div>
            
            <div class="slide" @mouseenter="activateSlide(2)" @mouseleave="deactivateSlide(2)">
              <img src="../assets/iso_consulting.png" alt="ISO Consulting" />
              <div class="slide-overlay">
                <h3>ISO Consulting</h3>
                <p>End-to-end consultancy for ISO certifications. Help businesses meet global standards with ease through comprehensive gap analysis and audit support.</p>
                <router-link to="/iso-consulting" class="slide-btn">Learn More</router-link>
              </div>
            </div>
            
            <div class="slide" @mouseenter="activateSlide(3)" @mouseleave="deactivateSlide(3)">
              <img src="../assets/feet_on_street_agents.png" alt="Feet on Street Agents" />
              <div class="slide-overlay">
                <h3>Feet on Street Agents</h3>
                <p>Bridging the gap between citizens and social welfare schemes. Market linkages, financial literacy, and government social security scheme access.</p>
                <router-link to="/feet-on-street-agents" class="slide-btn">Learn More</router-link>
              </div>
            </div>
            
            <div class="slide" @mouseenter="activateSlide(4)" @mouseleave="deactivateSlide(4)">
              <img src="../assets/banking_correspondents.png" alt="Banking Correspondents" />
              <div class="slide-overlay">
                <h3>Banking Correspondents</h3>
                <p>Facilitating financial inclusion by acquiring borrowers for loans. KYC verification, income verification, and field-level loan support.</p>
                <router-link to="/banking-correspondents" class="slide-btn">Learn More</router-link>
              </div>
            </div>
          </div>
          
          <!-- Pagination Dots Below Slider -->
          <div class="slide-dots">
            <span class="dot active" @click="goToSlide(0)"></span>
            <span class="dot" @click="goToSlide(1)"></span>
            <span class="dot" @click="goToSlide(2)"></span>
            <span class="dot" @click="goToSlide(3)"></span>
            <span class="dot" @click="goToSlide(4)"></span>
          </div>
      </div>
    </section>

    <!-- Services Overview -->
    <section class="services-overview section">
      <div class="container">
        <h2 class="section-title">Our Services</h2>
        
        <!-- First Container: E-Commerce Solutions -->
        <div class="service-container">
          <div class="service-content">
            <h3>E-Commerce Solutions</h3>
            <p>Comprehensive eCommerce solutions for businesses looking to establish or scale their online presence. Our solutions cater to sellers at various growth stages and are designed to integrate with ONDC for a seamless marketplace experience.</p>
                            <ul class="service-highlights">
                  <li class="animate-point" data-delay="0">Turnkey ONDC Seller Solutions</li>
                  <li class="animate-point" data-delay="1">Multi-Tenant & Multi-Vendor Infrastructure</li>
                  <li class="animate-point" data-delay="2">Headless Commerce Implementation</li>
                  <li class="animate-point" data-delay="3">Seller Store and Buyer App Development</li>
                  <li class="animate-point" data-delay="4">Integration & Support Services</li>
                </ul>
            <router-link to="/ecommerce-solutions" class="service-link">Learn More →</router-link>
          </div>
          <div class="service-image">
            <img src="../assets/e_commerce_solutions.png" alt="E-Commerce Solutions" style="height: 500px !important; width: auto !important; max-width: 100% !important; object-fit: contain !important;" />
          </div>
        </div>

        <!-- Second Container: IT Solutions -->
        <div class="service-container reverse">
          <div class="service-content">
            <h3>IT Solutions</h3>
            <p>At Sandhya Technology Solutions and Operations LLP, we provide cutting-edge IT solutions tailored to your business needs. Our expertise ensures your business remains competitive in the digital landscape.</p>
                            <ul class="service-highlights">
                  <li class="animate-point" data-delay="0">Custom Software Development</li>
                  <li class="animate-point" data-delay="1">Cloud Infrastructure & DevOps</li>
                  <li class="animate-point" data-delay="2">Cybersecurity & Compliance</li>
                  <li class="animate-point" data-delay="3">E-commerce Development</li>
                  <li class="animate-point" data-delay="4">Beckn Protocol Implementation</li>
                </ul>
            <router-link to="/it-solutions" class="service-link">Learn More →</router-link>
          </div>
          <div class="service-image">
            <img src="../assets/it_solutions.png" alt="IT Solutions" />
          </div>
        </div>

        <!-- Third Container: ISO Consulting -->
        <div class="service-container">
          <div class="service-content">
            <h3>ISO Consulting</h3>
            <p>Achieving ISO certification is crucial for organizations aiming for operational excellence, compliance, and customer trust. We offer end-to-end consultancy for ISO certifications, helping businesses meet global standards with ease.</p>
                            <ul class="service-highlights">
                  <li class="animate-point" data-delay="0">ISO 27001 – Information Security Management System</li>
                  <li class="animate-point" data-delay="1">ISO 9001 – Quality Management System</li>
                  <li class="animate-point" data-delay="2">ISO 14001 – Environmental Management System</li>
                  <li class="animate-point" data-delay="3">ISO 45001 – Occupational Health and Safety</li>
                  <li class="animate-point" data-delay="4">End-to-End Support (from gap analysis to audits)</li>
                </ul>
            <router-link to="/iso-consulting" class="service-link">Learn More →</router-link>
          </div>
          <div class="service-image">
            <img src="../assets/iso_consulting.png" alt="ISO Consulting" />
          </div>
        </div>

        <!-- Fourth Container: Feet on Street Agents -->
        <div class="service-container reverse">
          <div class="service-content">
            <h3>Feet on Street Agents</h3>
            <p>Our Feet on Street Agents play a crucial role in bridging the gap between citizens and social welfare schemes by facilitating access to essential government and financial programs.</p>
                            <ul class="service-highlights">
                  <li class="animate-point" data-delay="0">Market Linkages</li>
                  <li class="animate-point" data-delay="1">Access to Credit</li>
                  <li class="animate-point" data-delay="2">Financial & Digital Literacy</li>
                  <li class="animate-point" data-delay="3">Entrepreneurship Development Courses</li>
                  <li class="animate-point" data-delay="4">Unlocking Government Social Security Schemes</li>
                </ul>
            <router-link to="/feet-on-street-agents" class="service-link">Learn More →</router-link>
          </div>
          <div class="service-image">
            <img src="../assets/feet_on_street_agents.png" alt="Feet on Street Agents" />
          </div>
        </div>

        <!-- Fifth Container: Banking Correspondents -->
        <div class="service-container">
          <div class="service-content">
            <h3>Banking Correspondents</h3>
            <p>Our Banking Correspondents facilitate financial inclusion by acquiring borrowers for loans, enabling access to credit for underserved communities and businesses.</p>
                            <ul class="service-highlights">
                  <li class="animate-point" data-delay="0">Loan Acquisition & Processing</li>
                  <li class="animate-point" data-delay="1">KYC & Income Verification</li>
                  <li class="animate-point" data-delay="2">Bank Account Verification & Penny Drop Services</li>
                  <li class="animate-point" data-delay="3">Field-Level Loan Support</li>
                  <li class="animate-point" data-delay="4">Connecting with Financial Institutions</li>
                </ul>
            <router-link to="/banking-correspondents" class="service-link">Learn More →</router-link>
          </div>
          <div class="service-image">
            <img src="../assets/banking_correspondents.png" alt="Banking Correspondents" />
          </div>
        </div>
      </div>
    </section>

    <!-- Why Choose TechSandhya Section -->
    <section class="why-choose-section">
      <div class="container">
        <div class="section-header">
          <h2 class="section-title">Why Choose TechSandhya</h2>
          <p class="section-subtitle">Discover what makes us your trusted technology partner</p>
        </div>
        
        <div class="reasons-grid">
          <div class="reason-card">
            <div class="reason-icon">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
              </svg>
            </div>
            <div class="reason-content">
              <h3>Comprehensive end-to-end solutions</h3>
              <p>From concept to deployment, we handle every aspect of your project with precision and expertise.</p>
            </div>
          </div>
          
          <div class="reason-card">
            <div class="reason-icon">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"/>
              </svg>
            </div>
            <div class="reason-content">
              <h3>Expert team with industry experience</h3>
              <p>Our seasoned professionals bring years of real-world experience across diverse technology domains.</p>
            </div>
          </div>
          
          <div class="reason-card">
            <div class="reason-icon">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"/>
              </svg>
            </div>
            <div class="reason-content">
              <h3>Proven track record of success</h3>
              <p>Hundreds of successful projects delivered on time, within budget, and exceeding expectations.</p>
            </div>
          </div>
          
          <div class="reason-card">
            <div class="reason-icon">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"/>
              </svg>
            </div>
            <div class="reason-content">
              <h3>Personalized approach to every project</h3>
              <p>We understand your unique needs and tailor solutions that perfectly align with your business goals.</p>
            </div>
          </div>
          
          <div class="reason-card">
            <div class="reason-icon">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M18.364 5.636l-3.536 3.536m0 5.656l3.536 3.536M9.172 9.172L5.636 5.636m3.536 9.192L5.636 18.364M12 2.25a9.75 9.75 0 100 19.5 9.75 9.75 0 000-19.5z"/>
              </svg>
            </div>
            <div class="reason-content">
              <h3>Ongoing support and maintenance</h3>
              <p>Our commitment doesn't end with delivery. We provide continuous support to ensure your success.</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Get in Touch Form -->
    <GetInTouchForm />
  </div>
</template>

<script>
import GetInTouchForm from '../components/GetInTouchForm.vue'

export default {
  name: 'HomePage',
  components: {
    GetInTouchForm
  },
  data() {
    return {
      currentSlide: 0,
      slideInterval: null,
      animatedButtons: new Set()
    }
  },
  mounted() {
    this.startAutoSlide()
    this.setupBorderAnimations()
    this.setupPointAnimations()
  },
  beforeUnmount() {
    if (this.slideInterval) {
      clearInterval(this.slideInterval)
    }
  },
  methods: {
    navigateToService(path) {
      this.$router.push(path)
    },
    activateSlide(index) {
      this.currentSlide = index
      this.updateSlides()
      this.pauseAutoSlide()
    },
    deactivateSlide(index) {
      this.resumeAutoSlide()
    },
    goToSlide(index) {
      this.currentSlide = index
      this.updateSlides()
      this.resetAutoSlide()
    },
    updateSlides() {
      const slides = document.querySelectorAll('.slide')
      const dots = document.querySelectorAll('.dot')
      
      slides.forEach((slide, index) => {
        slide.classList.toggle('active', index === this.currentSlide)
      })
      
      dots.forEach((dot, index) => {
        dot.classList.toggle('active', index === this.currentSlide)
      })
    },
    nextSlide() {
      this.currentSlide = (this.currentSlide + 1) % 5
      this.updateSlides()
    },
    startAutoSlide() {
      this.slideInterval = setInterval(() => {
        this.nextSlide()
      }, 4000)
    },
    resetAutoSlide() {
      if (this.slideInterval) {
        clearInterval(this.slideInterval)
        this.startAutoSlide()
      }
    },
    pauseAutoSlide() {
      if (this.slideInterval) {
        clearInterval(this.slideInterval)
        this.slideInterval = null
      }
    },
    resumeAutoSlide() {
      if (!this.slideInterval) {
        this.startAutoSlide()
      }
    },
    
    // Setup border animations for Learn More buttons when they come into view
    setupBorderAnimations() {
      const buttons = document.querySelectorAll('.service-link')
      console.log('Found buttons:', buttons.length) // Debug log
      
      const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            const button = entry.target
            console.log('Button in view:', button) // Debug log
            if (!this.animatedButtons.has(button)) {
              this.animatedButtons.add(button)
              // Add animation class to trigger the border effect
              button.classList.add('animate-border')
              console.log('Added animate-border class to:', button) // Debug log
            }
          }
        })
      }, {
        threshold: 0.5, // Trigger when 50% of button is visible
        rootMargin: '0px 0px -50px 0px' // Start animation slightly before button is fully visible
      })
      
      buttons.forEach(button => {
        observer.observe(button)
        console.log('Observing button:', button) // Debug log
      })
    },

    // Setup point animations for service highlights when they come into view
    setupPointAnimations() {
      const serviceContainers = document.querySelectorAll('.service-container')
      
      const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            const container = entry.target
            const points = container.querySelectorAll('.animate-point')
            
            points.forEach((point, index) => {
              const delay = parseInt(point.getAttribute('data-delay')) * 200 // 200ms delay between each point
              setTimeout(() => {
                point.classList.add('point-visible')
              }, delay)
            })
          }
        })
      }, {
        threshold: 0.3, // Trigger when 30% of container is visible
        rootMargin: '0px 0px -100px 0px'
      })
      
      serviceContainers.forEach(container => {
        observer.observe(container)
      })
    }
  }
}
</script>

<style scoped>
.hero {
  background: linear-gradient(135deg, #547FAB 0%, #456789 100%);
  color: white;
  padding: 100px 0;
  min-height: 80vh;
  display: flex;
  align-items: center;
}

.hero .container {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 60px;
  align-items: center;
}

.hero-content h1 {
  font-size: 2rem;
  margin-bottom: 30px;
  line-height: 1.2;
}

.hero-content p {
  font-size: 1.2rem;
  margin-bottom: 20px;
  opacity: 0.9;
  line-height: 1.6;
}

.hero-btn {
  display: inline-block;
  margin-top: 30px;
  padding: 15px 30px;
  font-size: 1.1rem;
  background: white;
  color: #547FAB;
  text-decoration: none;
  border-radius: 8px;
  transition: all 0.3s ease;
}

.hero-btn:hover {
  background: #f8f9fa;
  transform: translateY(-2px);
}

/* Hero Slider */
.hero-slider {
  position: relative;
  width: 100%;
  height: 500px;
  border-radius: 15px;
  overflow: hidden;
  box-shadow: 0 20px 40px rgba(0,0,0,0.3);
  min-width: 400px;
  max-width: 500px;
  padding-bottom: 40px; /* increased bottom padding for pagination dots */
}

.slide {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  opacity: 0;
  transition: opacity 0.8s ease-in-out;
  cursor: pointer;
  padding: 0;
  margin: 0;
}

.slide.active {
  opacity: 1;
}

.slide img {
  width: 100%;
  height: 100%;
  object-fit: contain;
  transition: all 0.5s ease;
  padding: 0;
  margin: 0;
  position: absolute;
  top: 0;
  left: 0;
}

.slide-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(255, 255, 255, 0.9);
  backdrop-filter: blur(5px);
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  text-align: center;
  padding: 40px;
  opacity: 0;
  transform: translateY(20px);
  transition: all 0.5s ease;
}

.slide:hover .slide-overlay {
  opacity: 1;
  transform: translateY(0);
}

.slide-overlay h3 {
  color: #547FAB;
  font-size: 2rem;
  margin-bottom: 20px;
  animation: slideInDown 0.6s ease 0.2s both;
}

.slide-overlay p {
  color: #333;
  font-size: 1.1rem;
  line-height: 1.6;
  margin-bottom: 30px;
  max-width: 400px;
  animation: slideInUp 0.6s ease 0.4s both;
}

.slide-btn {
  display: inline-block;
  padding: 12px 30px;
  background: #547FAB;
  color: white;
  text-decoration: none;
  border-radius: 25px;
  font-weight: 600;
  transition: all 0.3s ease;
  animation: slideInUp 0.6s ease 0.6s both;
}

.slide-btn:hover {
  background: #456789;
  transform: translateY(-2px);
  box-shadow: 0 10px 20px rgba(84, 127, 171, 0.3);
}

/* Pagination Dots Below Slider */
.slide-dots {
  display: flex;
  gap: 10px; /* spacing between dots */
  justify-content: center;
  position: absolute;
  bottom: 10px; /* position dots within the bottom padding */
  left: 70%; /* positioned at 70% from the left edge */
  transform: translateX(-50%);
  width: auto;
}

.dot {
  width: 12px;
  height: 12px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.7);
  cursor: pointer;
  transition: all 0.3s ease;
  border: 2px solid transparent;
}

.dot.active {
  background: white;
  transform: scale(1.2);
  border-color: white;
}

  .dot:hover {
    background: white;
    transform: scale(1.1);
    border-color: #f0f0f0;
  }

/* Slide Animations */
@keyframes slideInDown {
  from {
    opacity: 0;
    transform: translateY(-30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes slideInUp {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}



/* Service Containers */
.service-container {
  display: flex;
  align-items: center;
  width: 100%;
  background: white;
  box-shadow: 0 10px 30px rgba(0,0,0,0.1);
  margin: 0;
  padding: 0;
}

.service-container.reverse {
  flex-direction: row-reverse;
}

.service-content {
  flex: 1;
  padding: 40px;
}

.service-content h3 {
  color: #547FAB;
  margin-bottom: 20px;
  font-size: 2rem;
  font-weight: 600;
}

.service-content p {
  color: #666;
  margin-bottom: 25px;
  line-height: 1.7;
  font-size: 1.1rem;
}

.service-highlights {
  list-style: none;
  padding: 0;
  margin-bottom: 30px;
}

.service-highlights li {
  padding: 8px 0;
  color: #555;
  position: relative;
  padding-left: 25px;
  font-size: 1rem;
}

.service-highlights li:before {
  content: "✓";
  color: #547FAB;
  position: absolute;
  left: 0;
  font-weight: bold;
  font-size: 1.1rem;
}

.service-link {
  color: #547FAB;
  text-decoration: none;
  font-weight: 600;
  font-size: 1.1rem;
  transition: color 0.3s ease;
  padding: 12px 25px;
  border: 2px solid #547FAB;
  border-radius: 25px;
  display: inline-block;
}

.service-link:hover {
  color: white;
  background: #547FAB;
}

/* Border animation for Learn More buttons when section comes into view */
.service-link {
  position: relative;
  overflow: hidden;
}

.service-link::before {
  content: '';
  position: absolute;
  top: -2px;
  left: 50%;
  width: 0;
  height: calc(100% + 4px);
  background: #547FAB;
  transition: all 1s ease-in-out;
  border-radius: 25px;
  z-index: 1;
  transform: translateX(-50%);
}

/* Animation trigger class */
.service-link.animate-border::before {
  width: calc(100% + 4px);
  box-shadow: 0 0 10px rgba(84, 127, 171, 0.6);
}

/* Point animation for service highlights */
.service-highlights .animate-point {
  opacity: 0;
  transform: translateX(-50px);
  transition: all 0.6s ease-out;
}

.service-highlights .animate-point.point-visible {
  opacity: 1;
  transform: translateX(0);
}

/* Why Choose TechSandhya Section */
.why-choose-section {
  padding: 80px 0 5px 0;
  background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
}

.section-header {
  text-align: center;
  margin-bottom: 60px;
}

.why-choose-section .section-title {
  color: #333;
  font-size: 3rem;
  margin-bottom: 20px;
  font-weight: 700;
  background: linear-gradient(135deg, #547FAB, #456789);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.section-subtitle {
  color: #666;
  font-size: 1.2rem;
  font-weight: 400;
  max-width: 600px;
  margin: 0 auto;
  line-height: 1.6;
}

.reasons-grid {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 40px;
  max-width: 1400px;
  margin: 0 auto 60px;
}

.reason-card {
  background: white;
  border-radius: 20px;
  padding: 40px 30px;
  text-align: center;
  box-shadow: 0 10px 30px rgba(0,0,0,0.1);
  transition: all 0.4s ease;
  border: 1px solid rgba(84, 127, 171, 0.1);
  position: relative;
  overflow: hidden;
  width: 350px;
  flex-shrink: 0;
}

.reason-card::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 4px;
  background: linear-gradient(90deg, #547FAB, #456789);
  transform: scaleX(0);
  transition: transform 0.4s ease;
}

.reason-card:hover::before {
  transform: scaleX(1);
}

.reason-card:hover {
  transform: translateY(-10px);
  box-shadow: 0 20px 40px rgba(84, 127, 171, 0.2);
}

.reason-icon {
  width: 80px;
  height: 80px;
  margin: 0 auto 25px;
  background: linear-gradient(135deg, #547FAB, #456789);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  transition: all 0.3s ease;
}

.reason-card:hover .reason-icon {
  transform: scale(1.1) rotate(5deg);
  box-shadow: 0 10px 25px rgba(84, 127, 171, 0.4);
}

.reason-icon svg {
  width: 40px;
  height: 40px;
}

.reason-content h3 {
  color: #333;
  font-size: 1.4rem;
  font-weight: 700;
  margin-bottom: 15px;
  line-height: 1.3;
}

.reason-content p {
  color: #666;
  font-size: 1rem;
  line-height: 1.6;
  margin: 0;
}



/* Border animation for Learn More buttons */
.service-link {
  position: relative;
  overflow: hidden;
}

.service-link::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(84, 127, 171, 0.3), transparent);
  transition: left 0.8s ease;
}

.service-link:hover::before {
  left: 100%;
}

.service-image {
  flex: 1;
  padding: 0;
  margin: 0;
}

/* Remove padding from first service image container */
.service-container:first-child .service-image {
  padding: 0;
  margin: 0;
}

.service-image img {
  width: 100%;
  height: 500px;
  object-fit: cover;
  display: block;
  box-shadow: 0 5px 15px rgba(0,0,0,0.2);
}

/* First and last service images - larger height */
.service-container:last-child .service-image img {
  height: 600px;
}

/* First container: let image take natural height */
.service-container:first-child {
  align-items: flex-start;       /* align content to top */
  min-height: auto;              /* remove forced height */
  padding-bottom: 0;
}

/* First image: display full height and scale proportionally - using more specific selector */
.services-overview .service-container:first-child .service-image img {
  width: auto !important;                   /* scale width automatically */
  max-width: 100% !important;               /* prevent overflow horizontally */
  height: 500px !important;                 /* reduced height to 500px */
  max-height: 500px !important;             /* margin: 0 !important; */
  display: block !important;
  object-fit: contain !important;           /* ensures no cropping */
}

@media (max-width: 768px) {
  .hero {
    padding: 60px 0;
  }
  
  .hero .container {
    grid-template-columns: 1fr;
    gap: 40px;
    text-align: center;
  }
  
  .hero-content h1 {
    font-size: 1.5rem;
  }
  
  .hero-slider {
    display: none; /* Hide hero slider on mobile */
  }
  
  .slide-dots {
    display: none; /* Hide pagination dots on mobile */
  }
  
  .slide-overlay {
    padding: 20px;
  }
  
  .slide-overlay h3 {
    font-size: 1.5rem;
    margin-bottom: 15px;
  }
  
  .slide-overlay p {
    font-size: 1rem;
    margin-bottom: 20px;
  }
  
  .slide-btn {
    padding: 10px 25px;
    font-size: 0.9rem;
  }
  
  .service-container {
    flex-direction: column;
  }
  
  .service-container.reverse {
    flex-direction: column;
  }
  
  /* Mobile: Show image first, then content */
  .service-image {
    order: -1;
  }
  
  .service-content {
    order: 1;
  }
  
  /* Mobile: Reduce height of first service image */
  .service-container:first-child .service-image img {
    height: 300px !important;
  }
  
  .service-content {
    padding: 30px 20px;
  }
  
  .service-content h3 {
    font-size: 1.5rem;
    margin-bottom: 15px;
  }
  
  .service-content p {
    font-size: 1rem;
    margin-bottom: 20px;
  }
  
  .service-image img {
    height: 400px;
  }
  
  /* Last service image - larger height on mobile */
  .service-container:last-child .service-image img {
    height: 500px;
  }
  
  /* First image - mobile styling - using more specific selector */
  .services-overview .service-container:first-child .service-image img {
    width: auto !important;
    max-width: 90% !important;
    height: 400px !important;
    max-height: 400px !important;
    object-fit: contain !important;
  }
  
  /* First container - mobile height adjustment */
  .service-container:first-child {
    align-items: flex-start;
    min-height: auto;
    padding-bottom: 30px;
  }

  /* Why Choose TechSandhya Section - Mobile */
  .why-choose-section {
    padding: 40px 0;
  }
  
  .why-choose-section .section-title {
    font-size: 1.5rem;
  }
  
  .section-subtitle {
    font-size: 1rem;
    padding: 0 20px;
  }
  
  .reasons-grid {
    grid-template-columns: 1fr;
    gap: 25px;
    padding: 0 20px;
  }
  
  .reason-card {
    padding: 30px 20px;
  }
  
  .reason-icon {
    width: 60px;
    height: 60px;
  }
  
  .reason-icon svg {
    width: 30px;
    height: 30px;
  }
  
  .reason-content h3 {
    font-size: 1.2rem;
  }
  
  .reason-content p {
    font-size: 0.9rem;
  }
  

}
</style>

