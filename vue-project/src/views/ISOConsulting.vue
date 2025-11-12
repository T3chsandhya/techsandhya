<template>
  <div class="iso-consulting-page">
    <!-- Hero Section -->
    <section class="hero">
      <div class="hero-content">
        <h1>ISO Consulting</h1>
        <p>
          End-to-end consultancy for ISO certifications. Help businesses meet global standards with ease through comprehensive gap analysis and audit support.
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
        <h2 class="section-title">Our ISO Consulting Services</h2>
        
        <div class="iso-standards">
                     <div class="standard-card">
             <h3>ISO 27001 – Information Security Management System</h3>
            <p>Comprehensive information security management system to protect your organization's data and information assets.</p>
                         <ul class="standard-features">
               <li class="animate-point" data-delay="0">Risk Assessment & Management</li>
               <li class="animate-point" data-delay="1">Security Controls Implementation</li>
               <li class="animate-point" data-delay="2">Incident Response Planning</li>
               <li class="animate-point" data-delay="3">Continuous Improvement</li>
             </ul>
          </div>

                     <div class="standard-card">
             <h3>ISO 9001 – Quality Management System</h3>
            <p>Quality management system to enhance customer satisfaction and improve organizational performance.</p>
                         <ul class="standard-features">
               <li class="animate-point" data-delay="0">Process Documentation</li>
               <li class="animate-point" data-delay="1">Quality Objectives & KPIs</li>
               <li class="animate-point" data-delay="2">Customer Focus & Satisfaction</li>
               <li class="animate-point" data-delay="3">Management Review & Audits</li>
             </ul>
          </div>

                     <div class="standard-card">
             <h3>ISO 14001 – Environmental Management System</h3>
            <p>Environmental management system to minimize environmental impact and ensure sustainable business practices.</p>
                         <ul class="standard-features">
               <li class="animate-point" data-delay="0">Environmental Policy & Objectives</li>
               <li class="animate-point" data-delay="1">Compliance & Legal Requirements</li>
               <li class="animate-point" data-delay="2">Waste Management & Reduction</li>
               <li class="animate-point" data-delay="3">Environmental Performance Monitoring</li>
             </ul>
          </div>

                     <div class="standard-card">
             <h3>ISO 45001 – Occupational Health and Safety</h3>
            <p>Occupational health and safety management system to protect workers and improve workplace safety.</p>
                         <ul class="standard-features">
               <li class="animate-point" data-delay="0">Hazard Identification & Risk Assessment</li>
               <li class="animate-point" data-delay="1">Safety Training & Awareness</li>
               <li class="animate-point" data-delay="2">Incident Investigation & Prevention</li>
               <li class="animate-point" data-delay="3">Emergency Preparedness & Response</li>
             </ul>
          </div>
        </div>

        <div class="consulting-process">
          <h3>Our End-to-End Support Process</h3>
          <div class="process-steps">
            <div class="step">
              <div class="step-number">1</div>
              <h4>Gap Analysis</h4>
              <p>Comprehensive assessment of current processes against ISO requirements</p>
            </div>
            <div class="step">
              <div class="step-number">2</div>
              <h4>Implementation Planning</h4>
              <p>Detailed roadmap and timeline for achieving certification</p>
            </div>
            <div class="step">
              <div class="step-number">3</div>
              <h4>System Development</h4>
              <p>Development and documentation of management systems</p>
            </div>
            <div class="step">
              <div class="step-number">4</div>
              <h4>Training & Awareness</h4>
              <p>Staff training and organizational change management</p>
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
  name: 'ISOConsulting',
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
      const standardCards = document.querySelectorAll('.standard-card')
      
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
      
      standardCards.forEach(card => {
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

.iso-standards {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 30px;
  margin-bottom: 60px;
}

.standard-card {
  background: white;
  border-radius: 15px;
  padding: 30px;
  box-shadow: 0 10px 30px rgba(0,0,0,0.1);
  transition: transform 0.3s ease;
}

.standard-card:hover {
  transform: translateY(-5px);
}



.standard-card h3 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.3rem;
}

.standard-card p {
  color: #666;
  margin-bottom: 20px;
  line-height: 1.6;
}

.standard-features {
  list-style: none;
  padding: 0;
}

.standard-features li {
  padding: 8px 0;
  border-bottom: 1px solid #eee;
  position: relative;
  padding-left: 20px;
  color: #555;
  opacity: 0;
  transform: translateX(-50px);
  transition: all 0.6s ease-out;
}

.standard-features li.point-visible {
  opacity: 1;
  transform: translateX(0);
}

.standard-features li:before {
  content: "✓";
  color: #547FAB;
  position: absolute;
  left: 0;
  font-weight: bold;
}

.standard-features li:last-child {
  border-bottom: none;
}

.consulting-process {
  background: #f8f9fa;
  padding: 40px;
  border-radius: 15px;
  margin-top: 40px;
}

.consulting-process h3 {
  color: #547FAB;
  font-size: 2rem;
  margin-bottom: 30px;
  text-align: center;
}

.process-steps {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 30px;
}

.step {
  background: white;
  padding: 25px;
  border-radius: 10px;
  text-align: center;
  box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

.step-number {
  width: 50px;
  height: 50px;
  background: #547FAB;
  color: white;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.5rem;
  font-weight: bold;
  margin: 0 auto 20px;
}

.step h4 {
  color: #547FAB;
  margin-bottom: 15px;
  font-size: 1.1rem;
}

.step p {
  color: #666;
  font-size: 0.9rem;
  line-height: 1.5;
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
  
  .iso-standards {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .process-steps {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .consulting-process {
    padding: 30px 20px;
  }
}
</style>

