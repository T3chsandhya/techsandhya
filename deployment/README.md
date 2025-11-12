# Deployment Files for TechSandhya & SellerKhoj

This folder contains all the necessary files to deploy both projects to AWS.

## Quick Start

1. **Ensure AWS CLI is configured**
   ```bash
   aws configure
   ```

2. **Build TechSandhya project**
   ```bash
   cd vue-project
   npm run build
   cd ..
   ```

3. **Prepare SellerKhoj dist files**
   - Place your SellerKhoj dist files in a folder called `sellerkhoj-dist`

4. **Run quick deployment**
   ```bash
   chmod +x quick-deploy.sh
   ./quick-deploy.sh
   ```

## Files Description

### Deployment Scripts
- `quick-deploy.sh` - Main deployment script for both projects
- `techsandhya-deploy.sh` - Deploys TechSandhya to S3
- `sellerkhoj-deploy.sh` - Deploys SellerKhoj to S3

### Route 53 Configuration
- `route53-techsandhya.json` - DNS config for techsandhya.com
- `route53-sellerkhoj.json` - DNS config for sellerkhoj.techsandhya.com

### Nginx Configuration
- `nginx-techsandhya.conf` - Web server config for main domain
- `nginx-sellerkhoj.conf` - Web server config for subdomain

### Server Setup
- `ec2-setup.sh` - Sets up Nginx on EC2 instance

### Documentation
- `DEPLOYMENT_GUIDE.md` - Comprehensive deployment guide
- `README.md` - This file

## Prerequisites

- AWS CLI installed and configured
- Domain registered on GoDaddy (techsandhya.com)
- EC2 instance running (webserver1)
- Route 53 hosted zone created
- Appropriate AWS permissions

## Architecture

```
techsandhya.com → Route 53 → EC2 (webserver1) → Nginx → /var/www/techsandhya
sellerkhoj.techsandhya.com → Route 53 → EC2 (webserver1) → Nginx → /var/www/sellerkhoj
```

## Support

For detailed instructions, see `DEPLOYMENT_GUIDE.md`
For issues, check the troubleshooting section in the guide

