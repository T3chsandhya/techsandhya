# TechSandhya & SellerKhoj Deployment Guide

This guide will help you deploy both projects to AWS using S3, Route 53, and EC2.

## Prerequisites

1. **AWS CLI configured** with appropriate permissions
2. **Domain registered** on GoDaddy (techsandhya.com)
3. **EC2 instance** (webserver1) running
4. **Route 53 hosted zone** created for techsandhya.com

## Project Structure

```
deployment/
├── techsandhya-deploy.sh      # S3 deployment for main project
├── sellerkhoj-deploy.sh       # S3 deployment for subdomain
├── route53-techsandhya.json   # Route 53 config for main domain
├── route53-sellerkhoj.json    # Route 53 config for subdomain
├── nginx-techsandhya.conf     # Nginx config for main domain
├── nginx-sellerkhoj.conf      # Nginx config for subdomain
├── ec2-setup.sh              # EC2 server setup script
└── DEPLOYMENT_GUIDE.md       # This file
```

## Step-by-Step Deployment

### 1. Deploy TechSandhya Main Project

```bash
# Make script executable
chmod +x deployment/techsandhya-deploy.sh

# Run deployment
./deployment/techsandhya-deploy.sh
```

This will:
- Create S3 bucket: `techsandhya-website`
- Upload dist files from `vue-project/dist/`
- Configure static website hosting
- Set public access policy

### 2. Deploy SellerKhoj Subdomain

```bash
# Make script executable
chmod +x deployment/sellerkhoj-deploy.sh

# Run deployment
./deployment/sellerkhoj-deploy.sh
```

This will:
- Create S3 bucket: `sellerkhoj-website`
- Upload dist files from `sellerkhoj-dist/`
- Configure static website hosting
- Set public access policy

### 3. Configure Route 53 DNS

#### For Main Domain (techsandhya.com)
```bash
# Get your hosted zone ID
aws route53 list-hosted-zones

# Update DNS records (replace Z1234567890 with your actual hosted zone ID)
aws route53 change-resource-record-sets \
  --hosted-zone-id Z1234567890 \
  --change-batch file://deployment/route53-techsandhya.json
```

#### For Subdomain (sellerkhoj.techsandhya.com)
```bash
# Update subdomain DNS records
aws route53 change-resource-record-sets \
  --hosted-zone-id Z1234567890 \
  --change-batch file://deployment/route53-sellerkhoj.json
```

### 4. Set Up EC2 Web Server

#### Upload Files to EC2
```bash
# Copy deployment files to EC2
scp -i your-key.pem -r deployment/ ec2-user@your-ec2-ip:~/

# SSH into EC2
ssh -i your-key.pem ec2-user@your-ec2-ip

# Run setup script
chmod +x ec2-setup.sh
./ec2-setup.sh
```

#### Upload Project Files
```bash
# For TechSandhya main project
scp -i your-key.pem -r vue-project/dist/* ec2-user@your-ec2-ip:~/techsandhya/

# For SellerKhoj subdomain
scp -i your-key.pem -r sellerkhoj-dist/* ec2-user@your-ec2-ip:~/sellerkhoj/

# SSH into EC2 and move files
ssh -i your-key.pem ec2-user@your-ec2-ip
sudo cp -r ~/techsandhya/* /var/www/techsandhya/
sudo cp -r ~/sellerkhoj/* /var/www/sellerkhoj/
sudo systemctl reload nginx
```

## DNS Configuration on GoDaddy

1. **Log into GoDaddy**
2. **Go to Domain Management** → techsandhya.com
3. **Click DNS Management**
4. **Update nameservers** to AWS nameservers:
   - ns-1234.awsdns-12.com
   - ns-5678.awsdns-34.net
   - ns-9012.awsdns-56.org
   - ns-3456.awsdns-78.co.uk

## SSL Certificate (Optional)

For HTTPS, you can use AWS Certificate Manager:

```bash
# Request certificate
aws acm request-certificate \
  --domain-names "techsandhya.com" "*.techsandhya.com" \
  --validation-method DNS \
  --region us-east-1

# Add validation records to Route 53
# (Follow AWS console instructions)
```

## Verification

### Check S3 Buckets
```bash
# List buckets
aws s3 ls

# Check website endpoints
aws s3 website s3://techsandhya-website --region us-east-1
aws s3 website s3://sellerkhoj-website --region us-east-1
```

### Check Route 53
```bash
# List hosted zones
aws route53 list-hosted-zones

# List resource record sets
aws route53 list-resource-record-sets --hosted-zone-id Z1234567890
```

### Check EC2
```bash
# SSH into EC2 and check Nginx status
sudo systemctl status nginx
sudo nginx -t
```

## Troubleshooting

### Common Issues

1. **S3 Bucket Already Exists**
   - Delete existing bucket: `aws s3 rb s3://bucket-name --force`
   - Or use different bucket names

2. **Permission Denied**
   - Ensure AWS CLI has proper IAM permissions
   - Check EC2 instance role permissions

3. **Nginx Configuration Error**
   - Check syntax: `sudo nginx -t`
   - Check logs: `sudo tail -f /var/log/nginx/error.log`

4. **DNS Not Propagating**
   - Wait 24-48 hours for DNS propagation
   - Verify nameservers are correctly set on GoDaddy

### Logs

```bash
# Nginx access logs
sudo tail -f /var/log/nginx/access.log

# Nginx error logs
sudo tail -f /var/log/nginx/error.log

# System logs
sudo journalctl -u nginx -f
```

## Security Considerations

1. **S3 Bucket Policies** - Only allow public read access
2. **EC2 Security Groups** - Allow HTTP (80) and HTTPS (443)
3. **Nginx Security Headers** - Already configured in nginx configs
4. **Regular Updates** - Keep EC2 instance and Nginx updated

## Cost Optimization

1. **S3 Storage** - Use lifecycle policies for old files
2. **Route 53** - Consider using Alias records for cost savings
3. **EC2** - Use appropriate instance size for your traffic

## Support

For issues or questions:
1. Check AWS CloudWatch logs
2. Review Nginx error logs
3. Verify DNS propagation with online tools
4. Check AWS service status page

