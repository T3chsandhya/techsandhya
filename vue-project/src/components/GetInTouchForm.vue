<template>
      <section class="get-in-touch">
      <!-- Notification Toast -->
      <transition name="notification">
        <div v-if="notification.show" :class="['notification', notification.type]">
          <div class="notification-content">
            <span class="notification-icon">{{ notification.type === 'success' ? '✓' : '✕' }}</span>
            <span class="notification-message">{{ notification.message }}</span>
          </div>
          <button class="notification-close" @click="hideNotification">×</button>
        </div>
      </transition>
      
      <div class="container">
        <div class="form-content">
          <h2>Get In Touch</h2>
          <p>Ready to transform your business? Let's discuss how we can help you achieve your goals.</p>
          
          <div class="form-wrapper">
            <div class="form-container">
              <form @submit.prevent="handleSubmit" class="contact-form">
                <div class="form-row">
                  <div class="form-group">
                    <label for="name">Full Name</label>
                    <input 
                      type="text" 
                      id="name" 
                      v-model="formData.name" 
                      required
                      placeholder="Enter your full name"
                    >
                  </div>
                  
                  <div class="form-group">
                    <label for="email">Email Address</label>
                    <input 
                      type="email" 
                      id="email" 
                      v-model="formData.email" 
                      required
                      placeholder="Enter your email address"
                    >
                  </div>
                  
                  <div class="form-group">
                    <label for="phone">Phone Number</label>
                    <input 
                      type="tel" 
                      id="phone" 
                      v-model="formData.phone" 
                      placeholder="Enter your phone number"
                    >
                  </div>
                </div>
                
                <div class="form-row">
                  <div class="form-group">
                    <label for="company">Company/Organization</label>
                    <input 
                      type="text" 
                      id="company" 
                      v-model="formData.company" 
                      placeholder="Enter company name"
                    >
                  </div>
                  
                  <div class="form-group">
                    <label for="service">Service of Interest</label>
                    <select id="service" v-model="formData.service">
                      <option value="">Select a service</option>
                      <option value="ecommerce">E-Commerce Solutions</option>
                      <option value="it-solutions">IT Solutions</option>
                      <option value="iso-consulting">ISO Consulting</option>
                      <option value="feet-on-street">Feet on Street Agents</option>
                      <option value="banking-correspondents">Banking Correspondents</option>
                      <option value="other">Other</option>
                    </select>
                  </div>
                  
                  <div class="form-group">
                    <label for="message">Message</label>
                    <textarea 
                      id="message" 
                      v-model="formData.message" 
                      rows="5" 
                      required
                      placeholder="Tell us about your project or requirements"
                    ></textarea>
                  </div>
                </div>
                
                <button type="submit" class="submit-btn" :disabled="isSubmitting">
                  <span v-if="!isSubmitting">Send Message</span>
                  <span v-else>Sending...</span>
                </button>
              </form>
            </div>
            
            <div class="reach-us-container">
              <h3>Reach Us</h3>
              <div class="contact-info">
                <div class="contact-item">
                  <h4>Email</h4>
                  <p>admin@techsandhya.com</p>
                </div>
                <div class="contact-item">
                  <h4>Number</h4>
                  <p>+91-9226697740</p>
                </div>
                <div class="contact-item">
                  <h4>Response Time</h4>
                  <p>We usually reply within 24 hours</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
</template>

<script>
import emailjs from '@emailjs/browser'
import { emailConfig } from '../config/email.js'

export default {
  name: 'GetInTouchForm',
  data() {
    return {
      formData: {
        name: '',
        email: '',
        phone: '',
        company: '',
        service: '',
        message: ''
      },
      isSubmitting: false,
      submitStatus: null, // 'success' or 'error'
      notification: {
        show: false,
        message: '',
        type: 'success' // 'success' or 'error'
      }
    }
  },
  methods: {
    async handleSubmit() {
      if (this.isSubmitting) return
      
      this.isSubmitting = true
      this.submitStatus = null
      
      try {
        const serviceName = this.getServiceName(this.formData.service)
        
        // Check if EmailJS is configured (using actual values now)
        const isEmailJSConfigured = 
          emailConfig.serviceId &&
          emailConfig.templateId &&
          emailConfig.publicKey &&
          emailConfig.serviceId !== 'YOUR_SERVICE_ID' &&
          emailConfig.templateId !== 'YOUR_TEMPLATE_ID' &&
          emailConfig.publicKey !== 'YOUR_PUBLIC_KEY'
        
        if (isEmailJSConfigured) {
          // Use EmailJS to send email
          // Template variables must match your EmailJS template: {{name}}, {{email}}, {{phone}}, {{company}}, {{service}}, {{message}}
          await emailjs.send(
            emailConfig.serviceId,
            emailConfig.templateId,
            {
              name: this.formData.name,
              email: this.formData.email,
              phone: this.formData.phone || 'Not provided',
              company: this.formData.company || 'Not provided',
              service: serviceName,
              message: this.formData.message
            },
            emailConfig.publicKey
          )
          
          this.submitStatus = 'success'
          this.showNotification('Thank you for your message! We will get back to you soon.', 'success')
        } else {
          // Fallback to mailto if EmailJS is not configured
          const subject = `Contact Form Submission from ${this.formData.name}`
          const emailBody = `
Name: ${this.formData.name}
Email: ${this.formData.email}
Phone: ${this.formData.phone || 'Not provided'}
Company: ${this.formData.company || 'Not provided'}
Service of Interest: ${serviceName}
Message:
${this.formData.message}
          `.trim()
          
          const mailtoLink = `mailto:${emailConfig.recipientEmail}?subject=${encodeURIComponent(subject)}&body=${encodeURIComponent(emailBody)}`
          window.location.href = mailtoLink
          
          this.submitStatus = 'success'
          this.showNotification('Thank you for your message! Your email client should open. If not, please contact us directly at ' + emailConfig.recipientEmail, 'success')
        }
        
        // Reset form
        this.formData = {
          name: '',
          email: '',
          phone: '',
          company: '',
          service: '',
          message: ''
        }
      } catch (error) {
        console.error('Error sending email:', error)
        this.submitStatus = 'error'
        this.showNotification('Sorry, there was an error sending your message. Please try again or contact us directly at ' + emailConfig.recipientEmail, 'error')
      } finally {
        this.isSubmitting = false
      }
    },
    getServiceName(serviceValue) {
      const services = {
        'ecommerce': 'E-Commerce Solutions',
        'it-solutions': 'IT Solutions',
        'iso-consulting': 'ISO Consulting',
        'feet-on-street': 'Feet on Street Agents',
        'banking-correspondents': 'Banking Correspondents',
        'other': 'Other'
      }
      return services[serviceValue] || 'Not specified'
    },
    showNotification(message, type = 'success') {
      this.notification = {
        show: true,
        message: message,
        type: type
      }
      // Auto-hide after 5 seconds
      setTimeout(() => {
        this.hideNotification()
      }, 5000)
    },
    hideNotification() {
      this.notification.show = false
    }
  }
}
</script>

<style scoped>
.get-in-touch {
  background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
  padding: 5px 0 80px 0;
  margin-top: 60px;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.form-content {
  text-align: center;
  max-width: 1200px;
  margin: 0 auto;
}

.form-wrapper {
  display: flex;
  gap: 40px;
  margin-top: 40px;
}

.form-container {
  width: 75%;
}

.reach-us-container {
  width: 25%;
  background: white;
  padding: 30px 30px 0px 30px;
  border-radius: 15px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
  text-align: left;
  height: fit-content;
}

.reach-us-container h3 {
  color: #2c3e50;
  font-size: 1.5rem;
  margin-bottom: 25px;
  font-weight: 700;
  font-family: 'Arial', sans-serif;
  text-align: center;
}

.contact-info {
  display: flex;
  flex-direction: column;
  gap: 25px;
}

.contact-item h4 {
  color: #547FAB;
  font-size: 1rem;
  font-weight: 600;
  margin-bottom: 8px;
  font-family: 'Arial', sans-serif;
}

.contact-item p {
  color: #6c757d;
  font-size: 0.9rem;
  line-height: 1.4;
  margin: 0;
  font-family: 'Arial', sans-serif;
}

.form-content h2 {
  color: #2c3e50;
  font-size: 2.5rem;
  margin-bottom: 20px;
  font-weight: 700;
  font-family: 'Arial', sans-serif;
}

.form-content p {
  color: #6c757d;
  font-size: 1.1rem;
  margin-bottom: 40px;
  line-height: 1.6;
  font-family: 'Arial', sans-serif;
}

.contact-form {
  background: white;
  padding: 40px;
  border-radius: 15px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
  text-align: left;
}

.form-row {
  display: grid;
  grid-template-columns: 1fr 1fr 1fr;
  gap: 20px;
  margin-bottom: 20px;
}

.form-group {
  margin-bottom: 25px;
}

.form-group label {
  display: block;
  margin-bottom: 8px;
  color: #2c3e50;
  font-weight: 600;
  font-size: 0.95rem;
  font-family: 'Arial', sans-serif;
}

.form-group input,
.form-group select,
.form-group textarea {
  width: 100%;
  padding: 12px 16px;
  border: 2px solid #e9ecef;
  border-radius: 8px;
  font-size: 1rem;
  font-family: 'Arial', sans-serif;
  transition: all 0.3s ease;
  background: white;
}

.form-group input:focus,
.form-group select:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #547FAB;
  box-shadow: 0 0 0 3px rgba(84, 127, 171, 0.1);
}

.form-group textarea {
  resize: vertical;
  min-height: 120px;
}

.submit-btn {
  background: linear-gradient(135deg, #547FAB 0%, #3a5f8a 100%);
  color: white;
  border: none;
  padding: 15px 30px;
  font-size: 1.1rem;
  font-weight: 600;
  font-family: 'Arial', sans-serif;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  width: 100%;
  margin-top: 10px;
}

.submit-btn:hover:not(:disabled) {
  background: linear-gradient(135deg, #3a5f8a 0%, #2c4a6b 100%);
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(84, 127, 171, 0.3);
}

.submit-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
  transform: none;
}

/* Responsive Design */
@media (max-width: 768px) {
  .form-wrapper {
    flex-direction: column;
    gap: 30px;
  }
  
  .form-container,
  .reach-us-container {
    width: 100%;
  }
  
  .form-row {
    grid-template-columns: 1fr;
  }
  
  .contact-form {
    padding: 30px 20px;
  }
  
  .form-content h2 {
    font-size: 2rem;
  }
  
  .get-in-touch {
    padding: 60px 0;
  }
}

@media (max-width: 480px) {
  .container {
    padding: 0 15px;
  }
  
  .contact-form {
    padding: 25px 15px;
  }
  
  .form-content h2 {
    font-size: 1.8rem;
  }
}

/* Notification Styles */
.notification {
  position: fixed;
  top: 20px;
  right: 20px;
  background: white;
  padding: 16px 20px;
  border-radius: 12px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 15px;
  min-width: 320px;
  max-width: 500px;
  z-index: 10000;
  animation: slideIn 0.3s ease-out;
  border-left: 4px solid;
}

.notification.success {
  border-left-color: #28a745;
}

.notification.error {
  border-left-color: #dc3545;
}

.notification-content {
  display: flex;
  align-items: center;
  gap: 12px;
  flex: 1;
}

.notification-icon {
  width: 24px;
  height: 24px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  font-size: 14px;
  flex-shrink: 0;
}

.notification.success .notification-icon {
  background: #28a745;
  color: white;
}

.notification.error .notification-icon {
  background: #dc3545;
  color: white;
}

.notification-message {
  color: #2c3e50;
  font-size: 0.95rem;
  line-height: 1.5;
  font-family: 'Arial', sans-serif;
}

.notification-close {
  background: none;
  border: none;
  font-size: 24px;
  color: #6c757d;
  cursor: pointer;
  padding: 0;
  width: 24px;
  height: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: color 0.2s ease;
  flex-shrink: 0;
}

.notification-close:hover {
  color: #2c3e50;
}

/* Notification Animation */
.notification-enter-active {
  animation: slideIn 0.3s ease-out;
}

.notification-leave-active {
  animation: slideOut 0.3s ease-in;
}

@keyframes slideIn {
  from {
    transform: translateX(100%);
    opacity: 0;
  }
  to {
    transform: translateX(0);
    opacity: 1;
  }
}

@keyframes slideOut {
  from {
    transform: translateX(0);
    opacity: 1;
  }
  to {
    transform: translateX(100%);
    opacity: 0;
  }
}

@media (max-width: 768px) {
  .notification {
    top: 10px;
    right: 10px;
    left: 10px;
    min-width: auto;
    max-width: none;
  }
}
</style>
