<template>
  <div class="ecommerce-page">
    <!-- Hero Section -->
    <section class="hero">
      <div class="hero-content">
        <h1>E-Commerce Solutions</h1>
        <p>
          We offer comprehensive eCommerce solutions for businesses looking to establish or scale their online presence. 
          Our solutions cater to sellers at various growth stages and are designed to integrate with ONDC for a seamless marketplace experience.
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
        <h2 class="section-title">Our E-commerce Offerings</h2>
        
        <div class="services-grid">
          <div class="service-card">
            <h3>Turnkey ONDC Seller Solutions</h3>
            <p>Complete end-to-end solutions for sellers to join the ONDC network and reach millions of customers nationwide.</p>
          </div>

          <div class="service-card">
            <h3>Multi-Tenant & Multi-Vendor Infrastructure</h3>
            <p>Scalable platform architecture that supports multiple vendors and tenants with robust management capabilities.</p>
          </div>

          <div class="service-card">
            <h3>Headless Commerce Implementation</h3>
            <p>Modern, flexible commerce architecture that separates frontend and backend for enhanced customization and performance.</p>
          </div>

          <div class="service-card">
            <h3>Seller Store and Buyer App Development</h3>
            <p>Custom mobile and web applications for both sellers and buyers, ensuring seamless user experience across platforms.</p>
          </div>

          <div class="service-card">
            <h3>Integration & Support Services</h3>
            <p>Comprehensive integration services with payment gateways, logistics providers, and third-party services.</p>
          </div>

          <div class="service-card">
            <h3>Seller Registration on the Seller Store</h3>
            <p>Streamlined onboarding process for sellers with automated verification and documentation support.</p>
          </div>
        </div>

        <div class="comprehensive-services">
          <h3>Comprehensive Support Services</h3>
          <div class="services-list">
            <div class="service-item">
              <h4>Licenses and Certifications</h4>
              <ul>
                <li>GST Registration</li>
                <li>Udyam Registration</li>
                <li>FSSAI Certification</li>
              </ul>
            </div>

            <div class="service-item">
              <h4>Operational Support</h4>
              <ul>
                <li>Cataloging for Sellers</li>
                <li>Inventory Management</li>
                <li>Order Fulfillment</li>
              </ul>
            </div>

            <div class="service-item">
              <h4>Customer Service</h4>
              <ul>
                <li>Customer Grievance Management</li>
                <li>Returns and Refunds Management</li>
                <li>24/7 Support Hotline</li>
              </ul>
            </div>

            <div class="service-item">
              <h4>Technical Support</h4>
              <ul>
                <li>Technology Support for Customization</li>
                <li>Operational and Technical Support to Sellers</li>
                <li>Support in Filing Tax Returns</li>
              </ul>
            </div>

            <div class="service-item">
              <h4>Marketing & Promotion Support</h4>
              <ul>
                <li>Digital Marketing (SEO, SEM, Social Media)</li>
                <li>Promotional Campaigns & Discount Management</li>
                <li>Seller Branding Assistance</li>
              </ul>
            </div>

            <div class="service-item">
              <h4>Training & Onboarding Support</h4>
              <ul>
                <li>Seller Training Sessions</li>
                <li>Easy-to-follow Documentation & Guides</li>
                <li>Hands-on Workshops for Technology Adoption</li>
              </ul>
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
  name: 'EcommerceSolutions',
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
    }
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

/* Services Details Section */
.services-details {
  padding: 80px 0;
  background: #f8f9fa;
}

.section-title {
  text-align: center;
  margin-bottom: 60px;
  color: #547FAB;
  font-size: 2.5rem;
  font-weight: 600;
}

.services-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 30px;
  margin-bottom: 80px;
}

.service-card {
  background: white;
  padding: 40px 30px;
  border-radius: 15px;
  box-shadow: 0 10px 30px rgba(0,0,0,0.1);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  border: 1px solid rgba(84, 127, 171, 0.1);
}

.service-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 20px 40px rgba(84, 127, 171, 0.2);
}

.service-card h3 {
  color: #547FAB;
  font-size: 1.4rem;
  margin-bottom: 20px;
  font-weight: 600;
}

.service-card p {
  color: #666;
  line-height: 1.6;
  font-size: 1rem;
}

/* Comprehensive Services */
.comprehensive-services {
  background: white;
  padding: 50px;
  border-radius: 20px;
  box-shadow: 0 15px 40px rgba(0,0,0,0.1);
}

.comprehensive-services h3 {
  text-align: center;
  color: #547FAB;
  font-size: 2rem;
  margin-bottom: 40px;
  font-weight: 600;
}

.services-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
}

.service-item {
  padding: 25px;
  background: #f8f9fa;
  border-radius: 15px;
  border: 1px solid rgba(84, 127, 171, 0.1);
}

.service-item h4 {
  color: #547FAB;
  font-size: 1.2rem;
  margin-bottom: 15px;
  font-weight: 600;
}

.service-item ul {
  list-style: none;
  padding: 0;
  margin: 0;
}

.service-item li {
  padding: 8px 0;
  color: #666;
  position: relative;
  padding-left: 25px;
  font-size: 0.95rem;
}

.service-item li:before {
  content: "✓";
  color: #547FAB;
  position: absolute;
  left: 0;
  font-weight: bold;
  font-size: 1rem;
}

/* Responsive Design */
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
  
  .services-details {
    padding: 60px 0;
  }
  
  .section-title {
    font-size: 2rem;
    margin-bottom: 40px;
  }
  
  .services-grid {
    grid-template-columns: 1fr;
    gap: 25px;
    margin-bottom: 60px;
  }
  
  .service-card {
    padding: 30px 25px;
  }
  
  .comprehensive-services {
    padding: 30px 25px;
  }
  
  .comprehensive-services h3 {
    font-size: 1.8rem;
    margin-bottom: 30px;
  }
  
  .services-list {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .service-item {
    padding: 20px;
  }
}
</style>

