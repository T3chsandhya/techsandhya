<template>
  <footer class="footer">
    <div class="container">
      <div class="footer-content">
        <div class="footer-section">
          <h3>TechSandhya</h3>
          <p>Sandhya Technology Solutions and Operations LLP</p>
          <p>Your trusted partner in delivering comprehensive solutions across multiple domains.</p>
        </div>
        
        <div class="footer-section">
          <h4>Quick Links</h4>
          <ul class="footer-links">
            <li><router-link to="/">Home</router-link></li>
            <li><router-link to="/ecommerce-solutions">E-Commerce Solutions</router-link></li>
            <li><router-link to="/it-solutions">IT Solutions</router-link></li>
            <li><router-link to="/iso-consulting">ISO Consulting</router-link></li>
            <li><router-link to="/feet-on-street-agents">Feet on Street Agents</router-link></li>
            <li><router-link to="/banking-correspondents">Banking Correspondents</router-link></li>
            <li><router-link to="/privacy-policy">Privacy Policy</router-link></li>
            <li><router-link to="/terms-and-conditions">Terms and Conditions</router-link></li>
          </ul>
        </div>
        
        <div class="footer-section">
          <h4>Contact Info</h4>
          <p>Email: admin@techsandhya.com</p>
          <p>Phone: +91-9226697740</p>
          <p>Website: www.techsandhya.com</p>
          <p><router-link to="/contact-us" class="footer-contact-link">Get In Touch</router-link></p>
        </div>
        
        <div class="footer-section">
          <h4>Follow Us</h4>
          <div class="social-links">
            <a href="https://www.linkedin.com/company/techsandhya/" target="_blank" rel="noopener noreferrer" class="social-link">LinkedIn</a>
            <a href="https://www.facebook.com/techsandhya" target="_blank" rel="noopener noreferrer" class="social-link">Facebook</a>
          </div>
        </div>
      </div>
      
      <div class="footer-bottom">
        <p>&copy; 2025 Sandhya Technology Solutions and Operations LLP. All rights reserved.</p>
      </div>
    </div>
  </footer>
</template>

<script>
export default {
  name: 'GlobalFooter'
}
</script>

<style scoped>
.footer {
  background: #547FAB;
  color: white;
  padding: 50px 0 20px;
  margin-top: auto;
}

.footer-content {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 40px;
  margin-bottom: 30px;
}

.footer-section h3 {
  font-size: 1.5rem;
  margin-bottom: 15px;
  color: white;
}

.footer-section h4 {
  font-size: 1.2rem;
  margin-bottom: 15px;
  color: white;
}

.footer-section p {
  margin-bottom: 10px;
  line-height: 1.6;
  opacity: 0.9;
}

.footer-links {
  list-style: none;
  padding: 0;
}

.footer-links li {
  margin-bottom: 8px;
}

.footer-links a {
  color: white;
  text-decoration: none;
  opacity: 0.9;
  transition: opacity 0.3s ease;
}

.footer-links a:hover {
  opacity: 1;
}

.footer-contact-link {
  color: white;
  text-decoration: none;
  opacity: 0.9;
  transition: opacity 0.3s ease;
  font-weight: 500;
}

.footer-contact-link:hover {
  opacity: 1;
  text-decoration: underline;
}

.social-links {
  display: flex;
  gap: 15px;
}

.social-link {
  color: white;
  text-decoration: none;
  padding: 8px 16px;
  border: 1px solid white;
  border-radius: 5px;
  transition: all 0.3s ease;
}

.social-link:hover {
  background: white;
  color: #547FAB;
}

.footer-bottom {
  border-top: 1px solid rgba(255,255,255,0.2);
  padding-top: 20px;
  text-align: center;
  opacity: 0.8;
}

@media (max-width: 768px) {
  .footer-content {
    grid-template-columns: 1fr;
    gap: 30px;
  }
  
  .footer {
    padding: 40px 0 20px;
  }
}
</style>

