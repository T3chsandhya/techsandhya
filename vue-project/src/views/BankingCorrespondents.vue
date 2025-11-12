<template>
  <div class="banking-correspondents-page">
    <!-- Hero Section -->
    <section class="hero">
      <div class="hero-content">
        <h1>Banking Correspondents</h1>
        <p>
          Facilitating financial inclusion by acquiring borrowers for loans. KYC verification, income verification, and field-level loan support.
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
        <h2 class="section-title">Key Functions</h2>
        
        <div class="services-grid">
                     <div class="service-card">
             <h3>Loan Acquisition & Processing</h3>
            <p>Streamlined loan processing from application to disbursement, ensuring quick turnaround times and efficient service delivery.</p>
            <ul class="service-features">
              <li class="animate-point" data-delay="0">Loan Application Collection</li>
              <li class="animate-point" data-delay="1">Document Verification</li>
              <li class="animate-point" data-delay="2">Processing & Approval</li>
              <li class="animate-point" data-delay="3">Disbursement Support</li>
            </ul>
          </div>

                     <div class="service-card">
             <h3>KYC & Income Verification</h3>
            <p>Comprehensive identity verification and income assessment to ensure compliance and risk mitigation.</p>
            <ul class="service-features">
              <li class="animate-point" data-delay="0">Identity Verification</li>
              <li class="animate-point" data-delay="1">Address Proof Validation</li>
              <li class="animate-point" data-delay="2">Income Documentation</li>
              <li class="animate-point" data-delay="3">Employment Verification</li>
            </ul>
          </div>

                     <div class="service-card">
             <h3>Bank Account Verification & Penny Drop Services</h3>
            <p>Secure verification of bank accounts and seamless penny drop services for loan disbursement.</p>
            <ul class="service-features">
              <li class="animate-point" data-delay="0">Account Number Validation</li>
              <li class="animate-point" data-delay="1">IFSC Code Verification</li>
              <li class="animate-point" data-delay="2">Penny Drop Testing</li>
              <li class="animate-point" data-delay="3">Transaction Confirmation</li>
            </ul>
          </div>

                     <div class="service-card">
             <h3>Field-Level Loan Support</h3>
            <p>On-ground support and assistance throughout the loan lifecycle, ensuring smooth customer experience.</p>
            <ul class="service-features">
              <li class="animate-point" data-delay="0">Field Visits & Support</li>
              <li class="animate-point" data-delay="1">Customer Education</li>
              <li class="animate-point" data-delay="2">Repayment Assistance</li>
              <li class="animate-point" data-delay="3">Grievance Resolution</li>
            </ul>
          </div>

                     <div class="service-card">
             <h3>Connecting with Financial Institutions</h3>
            <p>Strong partnerships with banks and financial institutions to provide diverse loan products and competitive rates.</p>
            <ul class="service-features">
              <li class="animate-point" data-delay="0">Bank Partnerships</li>
              <li class="animate-point" data-delay="1">Product Portfolio</li>
              <li class="animate-point" data-delay="2">Rate Negotiation</li>
              <li class="animate-point" data-delay="3">Relationship Management</li>
            </ul>
          </div>
        </div>

        <div class="benefits-section">
          <h3>Benefits of Our Banking Correspondent Services</h3>
          <div class="benefits-grid">
                         <div class="benefit-item">
               <h4>Quick Processing</h4>
               <p>Fast loan processing with minimal documentation requirements</p>
             </div>
             
             <div class="benefit-item">
               <h4>Local Presence</h4>
               <p>Field agents available in your locality for personalized service</p>
             </div>
             <div class="benefit-item">
               <h4>Digital Support</h4>
               <p>Technology-enabled processes for seamless experience</p>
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
  name: 'BankingCorrespondents',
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

.benefits-section {
  background: #f8f9fa;
  padding: 40px;
  border-radius: 15px;
  margin-top: 40px;
}

.benefits-section h3 {
  color: #547FAB;
  font-size: 2rem;
  margin-bottom: 30px;
  text-align: center;
}

.benefits-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
}

.benefit-item {
  background: white;
  padding: 30px;
  border-radius: 10px;
  text-align: center;
  box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}



.benefit-item h4 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.2rem;
}

.benefit-item p {
  color: #666;
  line-height: 1.6;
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
  
  .benefits-grid {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .benefits-section {
    padding: 30px 20px;
  }
}
</style>

