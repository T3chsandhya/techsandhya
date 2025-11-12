<template>
  <div class="privacy-policy-page">
    <!-- Hero Section -->
    <section class="hero">
      <div class="container">
        <div class="hero-content">
          <h1>Privacy Policy</h1>
          <p>We are committed to protecting the privacy of our users and clients. This Privacy Policy outlines how we collect, use, disclose, and safeguard your information when you visit our website or use our services.</p>
        </div>
      </div>
    </section>

    <!-- Policy Content -->
    <section class="policy-content section">
      <div class="container">
        <div class="policy-section">
          <h2>Information We Collect</h2>
          <div class="info-types">
            <div class="info-type">
              <h3>Personal Information</h3>
              <ul>
                <li>Name and contact details</li>
                <li>Email address</li>
                <li>Phone number</li>
                <li>Company/Organization name</li>
                <li>Service preferences</li>
              </ul>
            </div>
            <div class="info-type">
              <h3>Usage Data</h3>
              <ul>
                <li>Browser type and version</li>
                <li>IP address and location</li>
                <li>Pages visited and time spent</li>
                <li>Device information</li>
                <li>Referral sources</li>
              </ul>
            </div>
          </div>
        </div>

        <div class="policy-section">
          <h2>How We Use Your Information</h2>
          <div class="usage-grid">
            <div class="usage-item">
              <div class="usage-icon">📧</div>
              <h3>Respond to Inquiries</h3>
              <p>Process and respond to your service requests and inquiries promptly</p>
            </div>
            <div class="usage-item">
              <div class="usage-icon">🔧</div>
              <h3>Improve Services</h3>
              <p>Enhance our website functionality and service offerings based on usage patterns</p>
            </div>
            <div class="usage-item">
              <div class="usage-icon">📢</div>
              <h3>Send Updates</h3>
              <p>Provide relevant updates and information about our services (with consent)</p>
            </div>
            <div class="usage-item">
              <div class="usage-icon">⚖️</div>
              <h3>Legal Compliance</h3>
              <p>Ensure compliance with applicable laws and regulations</p>
            </div>
          </div>
        </div>

        <div class="policy-section">
          <h2>Data Protection & Sharing</h2>
          <div class="protection-info">
            <div class="protection-card">
              <h3>Data Security</h3>
              <p>We implement industry-standard security measures to protect your personal information from unauthorized access, alteration, disclosure, or destruction.</p>
            </div>
            <div class="protection-card">
              <h3>Data Sharing</h3>
              <p>We do not sell, trade, or rent your personal data to third parties. Information is only shared when legally required or with your explicit consent.</p>
            </div>
            <div class="protection-card">
              <h3>Third-Party Services</h3>
              <p>We may use trusted third-party service providers for website analytics and functionality, ensuring they maintain the same level of data protection.</p>
            </div>
          </div>
        </div>

        <div class="policy-section">
          <h2>Your Rights & Choices</h2>
          <div class="rights-list">
            <div class="right-item">
              <h3>Access & Update</h3>
              <p>You have the right to access, update, or correct your personal information stored in our systems.</p>
            </div>
            <div class="right-item">
              <h3>Data Deletion</h3>
              <p>You can request the deletion of your personal data, subject to legal and contractual obligations.</p>
            </div>
            <div class="right-item">
              <h3>Consent Withdrawal</h3>
              <p>You may withdraw your consent for data processing at any time by contacting us.</p>
            </div>
            <div class="right-item">
              <h3>Data Portability</h3>
              <p>You can request a copy of your personal data in a structured, machine-readable format.</p>
            </div>
          </div>
        </div>

        <div class="policy-section">
          <h2>Contact Information</h2>
          <div class="contact-info">
            <p>If you have any questions about this Privacy Policy or our data practices, please contact us:</p>
            <div class="contact-details">
              <p><strong>Email:</strong> privacy@techsandhya.com</p>
              <p><strong>Phone:</strong> +91-9226697740</p>
              <p><strong>Address:</strong> 14-B-102, Balaji Diamond, Purapada, Agashi Road, Virar West, Virar, Maharashtra 401303.</p>
            </div>
          </div>
        </div>

        <div class="policy-section">
          <h2>Policy Updates</h2>
          <p>We may update this Privacy Policy from time to time to reflect changes in our practices or applicable laws. We will notify you of any material changes by posting the updated policy on our website and updating the effective date.</p>
          <p><strong>Last Updated:</strong> September 2024</p>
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
  name: 'PrivacyPolicy',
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

.policy-content {
  background: #f8f9fa;
}

.policy-section {
  background: white;
  padding: 40px;
  border-radius: 15px;
  margin-bottom: 30px;
  box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

.policy-section h2 {
  color: #547FAB;
  font-size: 2rem;
  margin-bottom: 30px;
  border-bottom: 2px solid #547FAB;
  padding-bottom: 15px;
}

.info-types {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 30px;
}

.info-type h3 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.3rem;
}

.info-type ul {
  list-style: none;
  padding: 0;
}

.info-type li {
  padding: 8px 0;
  border-bottom: 1px solid #eee;
  position: relative;
  padding-left: 20px;
  color: #555;
}

.info-type li:before {
  content: "•";
  color: #547FAB;
  position: absolute;
  left: 0;
  font-weight: bold;
}

.usage-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
}

.usage-item {
  text-align: center;
  padding: 30px 20px;
  background: #f8f9fa;
  border-radius: 10px;
  border-left: 4px solid #547FAB;
}

.usage-icon {
  font-size: 3rem;
  margin-bottom: 20px;
}

.usage-item h3 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.2rem;
}

.usage-item p {
  color: #666;
  line-height: 1.6;
}

.protection-info {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 30px;
}

.protection-card {
  background: #f8f9fa;
  padding: 25px;
  border-radius: 10px;
  border-left: 4px solid #547FAB;
}

.protection-card h3 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.2rem;
}

.protection-card p {
  color: #666;
  line-height: 1.6;
}

.rights-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
}

.right-item {
  background: #f8f9fa;
  padding: 25px;
  border-radius: 10px;
  border-left: 4px solid #547FAB;
}

.right-item h3 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.2rem;
}

.right-item p {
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
  
  .policy-section {
    padding: 30px 20px;
  }
  
  .info-types,
  .usage-grid,
  .protection-info,
  .rights-list {
    grid-template-columns: 1fr;
    gap: 20px;
  }
}
</style>

