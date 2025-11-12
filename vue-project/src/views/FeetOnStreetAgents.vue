<template>
  <div class="feet-on-street-page">
    <!-- Hero Section -->
    <section class="hero">
      <div class="hero-content">
        <h1>Feet on Street Agents</h1>
        <p>
          Bridging the gap between citizens and social welfare schemes. Market linkages, financial literacy, and government social security scheme access.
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
        <h2 class="section-title">Services Offered</h2>
        
        <div class="services-grid">
                     <div class="service-card">
             <h3>Market Linkages</h3>
            <p>Connect local producers and artisans with broader markets, enabling economic growth and sustainability.</p>
                         <ul class="service-features">
               <li class="animate-point" data-delay="0">Local Market Development</li>
               <li class="animate-point" data-delay="1">Supply Chain Integration</li>
               <li class="animate-point" data-delay="2">Digital Market Access</li>
               <li class="animate-point" data-delay="3">Partnership Facilitation</li>
             </ul>
          </div>

                     <div class="service-card">
             <h3>Access to Credit</h3>
            <p>Facilitate access to financial services and credit facilities for underserved communities and small businesses.</p>
                         <ul class="service-features">
               <li class="animate-point" data-delay="0">Microfinance Connections</li>
               <li class="animate-point" data-delay="1">Loan Application Support</li>
               <li class="animate-point" data-delay="2">Financial Product Awareness</li>
               <li class="animate-point" data-delay="3">Credit Counseling</li>
             </ul>
          </div>

                     <div class="service-card">
             <h3>Financial & Digital Literacy</h3>
            <p>Empower communities with knowledge and skills for financial management and digital technology usage.</p>
                         <ul class="service-features">
               <li class="animate-point" data-delay="0">Financial Planning Workshops</li>
               <li class="animate-point" data-delay="1">Digital Banking Training</li>
               <li class="animate-point" data-delay="2">Budget Management Skills</li>
               <li class="animate-point" data-delay="3">Technology Adoption Support</li>
             </ul>
          </div>

                     <div class="service-card">
             <h3>Entrepreneurship Development Courses</h3>
            <p>Comprehensive training programs to develop entrepreneurial skills and business acumen.</p>
                         <ul class="service-features">
               <li class="animate-point" data-delay="0">Business Plan Development</li>
               <li class="animate-point" data-delay="1">Marketing Strategies</li>
               <li class="animate-point" data-delay="2">Financial Management</li>
               <li class="animate-point" data-delay="3">Legal Compliance</li>
             </ul>
          </div>

                     <div class="service-card">
             <h3>Unlocking Government Social Security Schemes</h3>
            <p>Guide citizens through government programs and ensure they receive entitled benefits and support.</p>
                         <ul class="service-features">
               <li class="animate-point" data-delay="0">Scheme Identification</li>
               <li class="animate-point" data-delay="1">Application Assistance</li>
               <li class="animate-point" data-delay="2">Documentation Support</li>
               <li class="animate-point" data-delay="3">Follow-up Services</li>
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
  name: 'FeetOnStreetAgents',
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
  margin-bottom: 60px;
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
  
  .hero .container {
    grid-template-columns: 1fr;
    gap: 40px;
    text-align: center;
  }
  
  .hero-content h1 {
    font-size: 2.5rem;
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
  

}
</style>

