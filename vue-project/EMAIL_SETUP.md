# Email Setup Guide

The contact form is configured to send emails to **firoz.k@techsandhya.com** when submitted.

## Current Implementation

The form currently uses a `mailto:` fallback which opens the user's email client. For a better production experience, you can set up EmailJS to send emails directly from the website.

## Setting Up EmailJS (Recommended for Production)

### Step 1: Create EmailJS Account
1. Go to [https://www.emailjs.com/](https://www.emailjs.com/)
2. Sign up for a free account (200 emails/month free)

### Step 2: Add Email Service
1. In EmailJS dashboard, go to **Email Services**
2. Click **Add New Service**
3. Choose your email provider (Gmail, Outlook, etc.)
4. Follow the setup instructions
5. Note your **Service ID**

### Step 3: Create Email Template
1. Go to **Email Templates** in EmailJS dashboard
2. Click **Create New Template**
3. Use this template structure:

```
Subject: Contact Form Submission from {{from_name}}

From: {{from_name}} ({{from_email}})
Phone: {{phone}}
Company: {{company}}
Service of Interest: {{service}}

Message:
{{message}}

---
Reply to: {{reply_to}}
```

4. Set the **To Email** field to: `firoz.k@techsandhya.com`
5. Note your **Template ID**

### Step 4: Get Public Key
1. Go to **Account** → **General**
2. Copy your **Public Key**

### Step 5: Configure in Project

#### Option A: Using Environment Variables (Recommended)
Create a `.env` file in the `vue-project` directory:

```env
VITE_EMAILJS_SERVICE_ID=your_service_id_here
VITE_EMAILJS_TEMPLATE_ID=your_template_id_here
VITE_EMAILJS_PUBLIC_KEY=your_public_key_here
```

#### Option B: Direct Configuration
Edit `vue-project/src/config/email.js` and replace the placeholder values:

```javascript
export const emailConfig = {
  serviceId: 'your_service_id_here',
  templateId: 'your_template_id_here',
  publicKey: 'your_public_key_here',
  recipientEmail: 'firoz.k@techsandhya.com'
}
```

### Step 6: Test
1. Restart your development server
2. Submit the contact form
3. Check that the email is received at firoz.k@techsandhya.com

## Alternative: Backend API

For production, you may also want to set up a backend API endpoint to handle email sending. This provides more control and security. You can modify the `handleSubmit` method in `GetInTouchForm.vue` to call your API endpoint instead.

## Current Behavior

- **Without EmailJS**: Form opens user's email client with pre-filled email to firoz.k@techsandhya.com
- **With EmailJS**: Form sends email directly to firoz.k@techsandhya.com without opening email client

