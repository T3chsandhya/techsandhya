<template>
  <div class="terms-conditions-page">
    <!-- Hero Section -->
    <section class="hero">
      <div class="container">
        <div class="hero-content">
          <h1>Terms and Conditions</h1>
          <p>Welcome to the website of Sandhya Technology Solutions and Operations LLP. By accessing or using our website and services, you agree to be bound by the following Terms and Conditions. Please read them carefully.</p>
        </div>
      </div>
    </section>

    <!-- Terms Content -->
    <section class="terms-content section">
      <div class="container">
        <div class="terms-section">
          <h2>1. Acceptance of Terms</h2>
          <p>By using our website, you confirm that you have read, understood, and agree to these Terms and Conditions. If you do not agree, please do not use our site.</p>
        </div>

        <div class="terms-section">
          <h2>2. Services</h2>
          <p>We provide various technology, consulting, and operational support services. The scope of services and deliverables will be defined through individual service agreements with clients.</p>
          <div class="services-list">
            <div class="service-item">
              <h3>Technology Solutions</h3>
              <ul>
                <li>Custom Software Development</li>
                <li>E-commerce Solutions</li>
                <li>IT Infrastructure Services</li>
                <li>Cloud & DevOps Solutions</li>
              </ul>
            </div>
            <div class="service-item">
              <h3>Consulting Services</h3>
              <ul>
                <li>ISO Certification Support</li>
                <li>Business Process Optimization</li>
                <li>Digital Transformation</li>
                <li>Compliance & Risk Management</li>
              </ul>
            </div>
            <div class="service-item">
              <h3>Operational Support</h3>
              <ul>
                <li>Feet on Street Agents</li>
                <li>Banking Correspondent Services</li>
                <li>Social Welfare Enablement</li>
                <li>Financial Inclusion Programs</li>
              </ul>
            </div>
          </div>
        </div>

        <div class="terms-section">
          <h2>3. Intellectual Property</h2>
          <p>All content on this site, including text, graphics, logos, images, and software, is the property of Sandhya Technology Solutions and Operations LLP and is protected by applicable copyright and trademark laws.</p>
          <div class="ip-rights">
            <div class="ip-item">
              <h3>Copyright Protection</h3>
              <p>All original content is copyrighted and may not be reproduced without permission.</p>
            </div>
            <div class="ip-item">
              <h3>Trademark Rights</h3>
              <p>Company names, logos, and service marks are registered trademarks.</p>
            </div>
            <div class="ip-item">
              <h3>Software & Code</h3>
              <p>Proprietary software and code are protected under intellectual property laws.</p>
            </div>
          </div>
        </div>

        <div class="terms-section">
          <h2>4. User Responsibilities</h2>
          <p>You agree to use the website only for lawful purposes and not engage in any activity that disrupts or interferes with the website.</p>
          <div class="responsibilities">
            <div class="responsibility-item">
              <div class="responsibility-icon">✅</div>
              <h3>Lawful Use</h3>
              <p>Use the website only for legitimate business and informational purposes</p>
            </div>
            <div class="responsibility-item">
              <div class="responsibility-icon">✅</div>
              <h3>Accurate Information</h3>
              <p>Provide accurate and truthful information when submitting forms</p>
            </div>
            <div class="responsibility-item">
              <div class="responsibility-icon">✅</div>
              <h3>Respectful Conduct</h3>
              <p>Maintain professional and respectful behavior while using our services</p>
            </div>
            <div class="responsibility-item">
              <div class="responsibility-icon">✅</div>
              <h3>Security</h3>
              <p>Maintain the security of your account and login credentials</p>
            </div>
          </div>
        </div>

        <div class="terms-section">
          <h2>5. Limitation of Liability</h2>
          <p>We are not liable for any indirect, incidental, or consequential damages that may result from the use of our website or services. We do not guarantee uninterrupted or error-free operation of the website.</p>
          <div class="liability-info">
            <div class="liability-card">
              <h3>Service Availability</h3>
              <p>While we strive for 99.9% uptime, we cannot guarantee uninterrupted service due to factors beyond our control.</p>
            </div>
            <div class="liability-card">
              <h3>Data Accuracy</h3>
              <p>Information provided is for general purposes only and should not be considered as professional advice.</p>
            </div>
            <div class="liability-card">
              <h3>Third-Party Content</h3>
              <p>We are not responsible for content provided by third parties or external websites.</p>
            </div>
          </div>
        </div>

        <div class="terms-section">
          <h2>6. Third-Party Links</h2>
          <p>Our website may contain links to external sites. We are not responsible for the content or practices of any third-party websites.</p>
        </div>

        <div class="terms-section">
          <h2>7. Modifications to Terms</h2>
          <p>We reserve the right to change or update these Terms and Conditions at any time. Continued use of the website signifies your acceptance of the updated terms.</p>
        </div>

        <div class="terms-section">
          <h2>8. Governing Law</h2>
          <p>These Terms and Conditions shall be governed by and construed in accordance with the laws of India. Any disputes arising from these terms shall be subject to the exclusive jurisdiction of the courts in Mumbai, Maharashtra.</p>
        </div>

        <div class="terms-section">
          <h2>Contact Information</h2>
          <div class="contact-info">
            <p>For questions about these Terms and Conditions, please contact us:</p>
            <div class="contact-details">
              <p><strong>Email:</strong> legal@techsandhya.com</p>
              <p><strong>Phone:</strong> +91-9226697740</p>
              <p><strong>Address:</strong> 14-B-102, Balaji Diamond, Purapada, Agashi Road, Virar West, Virar, Maharashtra 401303.</p>
            </div>
          </div>
        </div>

        <div class="terms-section">
          <h2>Effective Date</h2>
          <p><strong>Last Updated:</strong> September 2024</p>
          <p>These terms are effective immediately upon posting and apply to all users of our website and services.</p>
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
  name: 'TermsAndConditions',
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
  max-width: 800px;
  margin: 0 auto;
}

.terms-content {
  background: #f8f9fa;
}

.terms-section {
  background: white;
  padding: 40px;
  border-radius: 15px;
  margin-bottom: 30px;
  box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

.terms-section h2 {
  color: #547FAB;
  font-size: 2rem;
  margin-bottom: 20px;
  border-bottom: 2px solid #547FAB;
  padding-bottom: 15px;
}

.terms-section p {
  color: #666;
  line-height: 1.6;
  margin-bottom: 20px;
}

.services-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 30px;
  margin-top: 30px;
}

.service-item {
  background: #f8f9fa;
  padding: 25px;
  border-radius: 10px;
  border-left: 4px solid #547FAB;
}

.service-item h3 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.2rem;
}

.service-item ul {
  list-style: none;
  padding: 0;
}

.service-item li {
  padding: 8px 0;
  border-bottom: 1px solid #eee;
  position: relative;
  padding-left: 20px;
  color: #555;
}

.service-item li:before {
  content: "✓";
  color: #547FAB;
  position: absolute;
  left: 0;
  font-weight: bold;
}

.ip-rights {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
  margin-top: 30px;
}

.ip-item {
  background: #f8f9fa;
  padding: 25px;
  border-radius: 10px;
  border-left: 4px solid #547FAB;
}

.ip-item h3 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.2rem;
}

.ip-item p {
  color: #666;
  line-height: 1.6;
}

.responsibilities {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
  margin-top: 30px;
}

.responsibility-item {
  text-align: center;
  background: #f8f9fa;
  padding: 30px 20px;
  border-radius: 10px;
  border-left: 4px solid #547FAB;
}

.responsibility-icon {
  font-size: 3rem;
  margin-bottom: 20px;
}

.responsibility-item h3 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.2rem;
}

.responsibility-item p {
  color: #666;
  line-height: 1.6;
}

.liability-info {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 30px;
  margin-top: 30px;
}

.liability-card {
  background: #f8f9fa;
  padding: 25px;
  border-radius: 10px;
  border-left: 4px solid #547FAB;
}

.liability-card h3 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.2rem;
}

.liability-card p {
  color: #666;
  line-height: 1.6;
}

.contact-info {
  background: #f8f9fa;
  padding: 30px;
  border-radius: 10px;
  border-left: 4px solid #547FAB;
}

.contact-info p {
  color: #666;
  line-height: 1.6;
  margin-bottom: 20px;
}

.contact-details p {
  margin-bottom: 10px;
  color: #555;
}

.contact-details strong {
  color: #547FAB;
}

@media (max-width: 768px) {
  .hero {
    padding: 60px 0;
  }
  
  .hero-content h1 {
    font-size: 2.5rem;
  }
  
  .terms-section {
    padding: 30px 20px;
  }
  
  .services-list,
  .ip-rights,
  .responsibilities,
  .liability-info {
    grid-template-columns: 1fr;
    gap: 20px;
  }
}
</style>

