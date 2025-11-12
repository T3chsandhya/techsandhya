<template>
  <div class="contact-us-page">
    <!-- Hero Section -->
    <section class="hero">
      <div class="container">
        <div class="hero-content">
          <h1>Get in Touch</h1>
          <p>Looking to leverage our expertise for your business or community needs? Contact us today!</p>
        </div>
      </div>
    </section>

    <!-- Contact Information -->
    <section class="contact-info-section section">
      <div class="container">
        <h2 class="section-title">Contact Information</h2>
        
        <div class="contact-grid">
          <div class="contact-card">
            <div class="contact-icon">📧</div>
            <h3>Email</h3>
            <p class="contact-value">admin@techsandhya.com</p>
            <p class="contact-description">Send us an email anytime</p>
          </div>
          
          <div class="contact-card">
            <div class="contact-icon">📞</div>
            <h3>Phone</h3>
            <p class="contact-value">+91-9226697740</p>
            <p class="contact-description">Call us during business hours</p>
          </div>
          
          <div class="contact-card">
            <div class="contact-icon">🌐</div>
            <h3>Website</h3>
            <p class="contact-value">www.techsandhya.com</p>
            <p class="contact-description">Visit our website for more info</p>
          </div>
          
          <div class="contact-card">
            <div class="contact-icon">📍</div>
            <h3>Address</h3>
            <p>Sandhya Technology Solutions and Operations LLP</p>
            <p>14-B-102, Balaji Diamond, Purapada, Agashi Road, Virar West, Virar, Maharashtra 401303.</p>
          </div>
        </div>

        <div class="office-hours">
          <h3>Office Hours</h3>
          <div class="hours-grid">
            <div class="hours-item">
              <span class="day">Monday - Friday</span>
              <span class="time">9:00 AM - 6:00 PM</span>
            </div>
            <div class="hours-item">
              <span class="day">Saturday</span>
              <span class="time">9:00 AM - 2:00 PM</span>
            </div>
            <div class="hours-item">
              <span class="day">Sunday</span>
              <span class="time">Closed</span>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Services Overview -->
    <section class="services-overview section">
      <div class="container">
        <h2 class="section-title">Our Services</h2>
        <p class="section-subtitle">Choose from our comprehensive range of services</p>
        
        <div class="services-grid">
          <div class="service-item">
            <h3>E-Commerce Solutions</h3>
            <p>Turnkey ONDC seller solutions, multi-vendor infrastructure, and complete e-commerce development.</p>
            <router-link to="/ecommerce-solutions" class="service-link">Learn More →</router-link>
          </div>
          
          <div class="service-item">
            <h3>IT Solutions</h3>
            <p>Custom software development, cloud infrastructure, cybersecurity, and digital transformation.</p>
            <router-link to="/it-solutions" class="service-link">Learn More →</router-link>
          </div>
          
          <div class="service-item">
            <h3>ISO Consulting</h3>
            <p>End-to-end ISO certification support for quality, security, and environmental management.</p>
            <router-link to="/iso-consulting" class="service-link">Learn More →</router-link>
          </div>
          
          <div class="service-item">
            <h3>Feet on Street Agents</h3>
            <p>Social welfare enablement, financial literacy, and government scheme facilitation.</p>
            <router-link to="/feet-on-street-agents" class="service-link">Learn More →</router-link>
          </div>
          
          <div class="service-item">
            <h3>Banking Correspondents</h3>
            <p>Financial inclusion services, loan processing, and banking correspondent solutions.</p>
            <router-link to="/banking-correspondents" class="service-link">Learn More →</router-link>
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
  name: 'ContactUs',
  components: {
    GetInTouchForm
  }
}
</script>

<style scoped>
.hero {
  background: linear-gradient(135deg, #547FAB 0%, #456789 100%);
  color: white;
  padding: 80px 0;
  text-align: center;
}

.hero-content h1 {
  font-size: 3rem;
  margin-bottom: 30px;
  line-height: 1.2;
}

.hero-content p {
  font-size: 1.2rem;
  line-height: 1.6;
  opacity: 0.9;
  max-width: 600px;
  margin: 0 auto;
}

.contact-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
  margin-bottom: 50px;
}

.contact-card {
  background: white;
  padding: 40px 30px;
  border-radius: 16px;
  text-align: center;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  transition: all 0.3s ease;
  border: 1px solid #e9ecef;
  position: relative;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 240px;
}

.contact-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 30px rgba(84, 127, 171, 0.2);
  border-color: #547FAB;
}

.contact-icon {
  font-size: 3rem;
  margin-bottom: 20px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 70px;
  height: 70px;
  background: #f0f4f8;
  border-radius: 50%;
  transition: all 0.3s ease;
}

.contact-card:hover .contact-icon {
  background: #e8f0f8;
  transform: scale(1.05);
}

.contact-card h3 {
  color: #2c3e50;
  margin-bottom: 12px;
  font-size: 1.3rem;
  font-weight: 600;
}

.contact-value {
  font-size: 1.05rem;
  font-weight: 600;
  color: #547FAB;
  margin: 10px 0 8px 0;
  word-break: break-word;
  line-height: 1.5;
}

.contact-description {
  font-size: 0.9rem;
  color: #6c757d;
  margin-top: 8px;
  line-height: 1.5;
}

.contact-card p {
  margin: 0;
  line-height: 1.6;
}

.contact-card p:last-child {
  margin-bottom: 0;
}

/* Special styling for address card */
.contact-card:nth-child(4) {
  grid-column: span 1;
  min-height: 220px;
}

.contact-card:nth-child(4) p {
  font-size: 0.95rem;
  line-height: 1.7;
}

.contact-card:nth-child(4) p:first-of-type {
  font-weight: 600;
  color: #2c3e50;
  margin-bottom: 10px;
  font-size: 1rem;
}

.contact-card:nth-child(4) p:last-of-type {
  color: #666;
  font-size: 0.9rem;
}

.office-hours {
  background: #f8f9fa;
  padding: 40px;
  border-radius: 15px;
  text-align: center;
}

.office-hours h3 {
  color: #547FAB;
  font-size: 2rem;
  margin-bottom: 30px;
}

.hours-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
  max-width: 1000px;
  margin: 0 auto;
}

.hours-item {
  background: white;
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

.day {
  display: block;
  font-weight: 600;
  color: #547FAB;
  margin-bottom: 8px;
}

.time {
  color: #666;
  font-size: 0.9rem;
}

.services-overview {
  background: #f8f9fa;
}

.section-subtitle {
  text-align: center;
  margin-bottom: 50px;
  color: #666;
  font-size: 1.1rem;
  max-width: 600px;
  margin-left: auto;
  margin-right: auto;
}

.services-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 30px;
}

.service-item {
  background: white;
  padding: 30px;
  border-radius: 15px;
  box-shadow: 0 10px 30px rgba(0,0,0,0.1);
  transition: transform 0.3s ease;
  border-left: 4px solid #547FAB;
}

.service-item:hover {
  transform: translateY(-5px);
}

.service-item h3 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.3rem;
}

.service-item p {
  color: #666;
  margin-bottom: 20px;
  line-height: 1.6;
}

.service-link {
  color: #547FAB;
  text-decoration: none;
  font-weight: 600;
  transition: color 0.3s ease;
}

.service-link:hover {
  color: #456789;
}

@media (max-width: 768px) {
  .hero {
    padding: 60px 0;
  }
  
  .hero-content h1 {
    font-size: 2.5rem;
  }
  
  .contact-grid {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .hours-grid {
    grid-template-columns: 1fr;
    gap: 15px;
  }
  
  .services-grid {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .office-hours {
    padding: 30px 20px;
  }
}
</style>

