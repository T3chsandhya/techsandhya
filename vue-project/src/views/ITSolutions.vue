<template>
  <div class="it-solutions-page">
    <!-- Hero Section -->
    <section class="hero">
      <div class="hero-content">
        <h1>IT Solutions</h1>
        <p>
          At Sandhya Technology Solutions and Operations LLP, we provide cutting-edge IT solutions tailored to your business needs. 
          Our expertise ensures your business remains competitive in the digital landscape.
        </p>
        <div class="hero-buttons">
          <button class="hero-btn why-us-btn" @click="scrollToWhyUs">Why Us</button>
          <button class="hero-btn contact-btn" @click="scrollToContact">Get In Touch</button>
        </div>
      </div>
    </section>

    <!-- Services Details -->
    <section class="services-details section">
      <div class="container">
        <h2 class="section-title">Our IT Services</h2>
        
        <div class="services-grid">
                     <div class="service-card">
             <h3>Custom Software Development</h3>
            <p>Tailored software solutions designed specifically for your business requirements, ensuring optimal performance and user experience.</p>
                         <ul class="service-features">
               <li class="animate-point" data-delay="0">Web Applications</li>
               <li class="animate-point" data-delay="1">Mobile Applications</li>
               <li class="animate-point" data-delay="2">Desktop Software</li>
               <li class="animate-point" data-delay="3">API Development</li>
             </ul>
          </div>

                     <div class="service-card">
             <h3>Cloud Infrastructure & DevOps</h3>
            <p>Scalable cloud solutions and streamlined development operations to accelerate your software delivery pipeline.</p>
                         <ul class="service-features">
               <li class="animate-point" data-delay="0">Cloud Migration</li>
               <li class="animate-point" data-delay="1">Infrastructure as Code</li>
               <li class="animate-point" data-delay="2">CI/CD Pipeline Setup</li>
               <li class="animate-point" data-delay="3">Monitoring & Logging</li>
             </ul>
          </div>

                     <div class="service-card">
             <h3>Cybersecurity & Compliance</h3>
            <p>Comprehensive security solutions to protect your digital assets and ensure regulatory compliance across all platforms.</p>
                         <ul class="service-features">
               <li class="animate-point" data-delay="0">Security Audits</li>
               <li class="animate-point" data-delay="1">Penetration Testing</li>
               <li class="animate-point" data-delay="2">Compliance Frameworks</li>
               <li class="animate-point" data-delay="3">Incident Response</li>
             </ul>
          </div>

                     <div class="service-card">
             <h3>E-commerce Development</h3>
            <p>Modern e-commerce platforms built with cutting-edge technologies to drive sales and enhance customer experience.</p>
                         <ul class="service-features">
               <li class="animate-point" data-delay="0">B2B & B2C Platforms</li>
               <li class="animate-point" data-delay="1">Payment Gateway Integration</li>
               <li class="animate-point" data-delay="2">Inventory Management</li>
               <li class="animate-point" data-delay="3">Analytics & Reporting</li>
             </ul>
          </div>

                     <div class="service-card">
             <h3>Beckn Protocol Implementation</h3>
            <p>Implementation of the Beckn protocol to enable decentralized commerce networks and seamless service discovery.</p>
                         <ul class="service-features">
               <li class="animate-point" data-delay="0">Protocol Integration</li>
               <li class="animate-point" data-delay="1">Network Setup</li>
               <li class="animate-point" data-delay="2">API Development</li>
               <li class="animate-point" data-delay="3">Testing & Validation</li>
             </ul>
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
  name: 'ITSolutions',
  components: {
    GetInTouchForm
  },
  methods: {
    scrollToWhyUs() {
      // Redirect to homepage and scroll to Why Us section
      this.$router.push('/').then(() => {
        this.$nextTick(() => {
          setTimeout(() => {
            const whyUsSection = document.querySelector('.why-choose-section')
            if (whyUsSection) {
              whyUsSection.scrollIntoView({ behavior: 'smooth' })
            }
          }, 100)
        })
      })
    },
    scrollToContact() {
      // Navigate to Contact Us page
      this.$router.push('/contact-us')
    },
    setupPointAnimations() {
      const serviceCards = document.querySelectorAll('.service-card')
      
      const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            const card = entry.target
            const points = card.querySelectorAll('.animate-point')
            
            points.forEach((point, index) => {
              const delay = parseInt(point.getAttribute('data-delay')) * 200 // 200ms delay between each point
              setTimeout(() => {
                point.classList.add('point-visible')
              }, delay)
            })
          }
        })
      }, {
        threshold: 0.3, // Trigger when 30% of card is visible
        rootMargin: '0px 0px -100px 0px'
      })
      
      serviceCards.forEach(card => {
        observer.observe(card)
      })
    }
  },
  mounted() {
    this.setupPointAnimations()
  }
}
</script>

<style scoped>
.hero {
  background: linear-gradient(135deg, #547FAB 0%, #456789 100%);
  color: white;
  padding: 120px 0;
  min-height: 70vh;
  display: flex;
  align-items: center;
  position: relative;
  overflow: hidden;
}

.hero::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' aria-hidden='true' role='presentation' viewBox='0 0 100 100'><defs><pattern id='grid' width='10' height='10' patternUnits='userSpaceOnUse'><path d='M 10 0 L 0 0 0 10' fill='none' stroke='rgba(255,255,255,0.1)' stroke-width='0.5'/></pattern></defs><rect width='100' height='100' fill='url(%23grid)'/></svg>");
  opacity: 0.3;
  pointer-events: none;
}

.hero-content {
  position: relative;
  z-index: 2;
  max-width: 900px;
  margin: 0 auto;
  text-align: center;
  padding: 0 20px;
}

.hero-content h1 {
  font-size: 4rem;
  margin-bottom: 25px;
  line-height: 1.1;
  font-weight: 800;
  text-shadow: 0 4px 8px rgba(0,0,0,0.3);
  color: white;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.hero-content p {
  font-size: 1.3rem;
  line-height: 1.7;
  opacity: 0.95;
  max-width: 800px;
  margin: 0 auto;
  font-weight: 400;
  text-shadow: 0 2px 4px rgba(0,0,0,0.2);
}

.hero-buttons {
  display: flex;
  gap: 20px;
  justify-content: center;
  margin-top: 40px;
  flex-wrap: wrap;
}

.hero-btn {
  padding: 15px 30px;
  font-size: 1.1rem;
  font-weight: 600;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  text-decoration: none;
  display: inline-block;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.why-us-btn {
  background: rgba(255, 255, 255, 0.2);
  color: white;
  border: 2px solid white;
}

.why-us-btn:hover {
  background: white;
  color: #547FAB;
  transform: translateY(-2px);
}

.contact-btn {
  background: white;
  color: #547FAB;
}

.contact-btn:hover {
  background: #f8f9fa;
  transform: translateY(-2px);
  box-shadow: 0 5px 15px rgba(0,0,0,0.2);
}

.hero-image img {
  width: 100%;
  height: auto;
  border-radius: 15px;
  box-shadow: 0 20px 40px rgba(0,0,0,0.3);
}

.services-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 30px;
  margin-top: 50px;
}

.service-card {
  background: white;
  border-radius: 15px;
  padding: 30px;
  box-shadow: 0 10px 30px rgba(0,0,0,0.1);
  transition: transform 0.3s ease;
}

.service-card:hover {
  transform: translateY(-5px);
}



.service-card h3 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.3rem;
}

.service-card p {
  color: #666;
  margin-bottom: 20px;
  line-height: 1.6;
}

.service-features {
  list-style: none;
  padding: 0;
}

.service-features li {
  padding: 8px 0;
  border-bottom: 1px solid #eee;
  position: relative;
  padding-left: 20px;
  color: #555;
  opacity: 0;
  transform: translateX(-50px);
  transition: all 0.6s ease-out;
}

.service-features li.point-visible {
  opacity: 1;
  transform: translateX(0);
}

.service-features li:before {
  content: "✓";
  color: #547FAB;
  position: absolute;
  left: 0;
  font-weight: bold;
}

.service-features li:last-child {
  border-bottom: none;
}

@media (max-width: 768px) {
  .hero {
    padding: 80px 0;
    min-height: 60vh;
  }
  
  .hero-content h1 {
    font-size: 2.5rem;
    margin-bottom: 20px;
  }
  
  .hero-content p {
    font-size: 1.1rem;
    line-height: 1.6;
  }
  
  .hero-buttons {
    gap: 15px;
    margin-top: 30px;
  }
  
  .hero-btn {
    padding: 12px 25px;
    font-size: 1rem;
  }
  
  .services-grid {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .service-card {
    padding: 25px;
  }
}
</style>

