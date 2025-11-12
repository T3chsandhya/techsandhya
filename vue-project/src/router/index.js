import { createRouter, createWebHistory } from 'vue-router'
import HomePage from '../views/HomePage.vue'
import EcommerceSolutions from '../views/EcommerceSolutions.vue'
import ITSolutions from '../views/ITSolutions.vue'
import ISOConsulting from '../views/ISOConsulting.vue'
import FeetOnStreetAgents from '../views/FeetOnStreetAgents.vue'
import BankingCorrespondents from '../views/BankingCorrespondents.vue'
import PrivacyPolicy from '../views/PrivacyPolicy.vue'
import TermsAndConditions from '../views/TermsAndConditions.vue'
import ContactUs from '../views/ContactUs.vue'

const routes = [
  {
    path: '/',
    name: 'Home',
    component: HomePage,
    meta: { title: 'Home - TechSandhya' }
  },
  {
    path: '/ecommerce-solutions',
    name: 'EcommerceSolutions',
    component: EcommerceSolutions,
    meta: { title: 'E-Commerce Solutions - TechSandhya' }
  },
  {
    path: '/it-solutions',
    name: 'ITSolutions',
    component: ITSolutions,
    meta: { title: 'IT Solutions - TechSandhya' }
  },
  {
    path: '/iso-consulting',
    name: 'ISOConsulting',
    component: ISOConsulting,
    meta: { title: 'ISO Consulting - TechSandhya' }
  },
  {
    path: '/feet-on-street-agents',
    name: 'FeetOnStreetAgents',
    component: FeetOnStreetAgents,
    meta: { title: 'Feet on Street Agents - TechSandhya' }
  },
  {
    path: '/banking-correspondents',
    name: 'BankingCorrespondents',
    component: BankingCorrespondents,
    meta: { title: 'Banking Correspondents - TechSandhya' }
  },
  {
    path: '/privacy-policy',
    name: 'PrivacyPolicy',
    component: PrivacyPolicy,
    meta: { title: 'Privacy Policy - TechSandhya' }
  },
  {
    path: '/terms-and-conditions',
    name: 'TermsAndConditions',
    component: TermsAndConditions,
    meta: { title: 'Terms and Conditions - TechSandhya' }
  },
  {
    path: '/contact-us',
    name: 'ContactUs',
    component: ContactUs,
    meta: { title: 'Contact Us - TechSandhya' }
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior(to, from, savedPosition) {
    // If there's a saved position (e.g., browser back/forward), use it
    if (savedPosition) {
      return savedPosition
    }
    // Otherwise, scroll to top
    return { top: 0, behavior: 'smooth' }
  }
})

router.beforeEach((to, from, next) => {
  document.title = to.meta.title || 'TechSandhya'
  next()
})

export default router

