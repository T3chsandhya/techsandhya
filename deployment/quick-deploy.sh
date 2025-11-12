#!/bin/bash

# Quick Deployment Script for TechSandhya & SellerKhoj
# This script will deploy both projects to AWS

echo "🚀 Quick Deployment for TechSandhya & SellerKhoj"
echo "================================================"

# Check if AWS CLI is configured
if ! aws sts get-caller-identity &> /dev/null; then
    echo "❌ AWS CLI not configured. Please run 'aws configure' first."
    exit 1
fi

# Check if required directories exist
if [ ! -d "vue-project/dist" ]; then
    echo "❌ TechSandhya dist folder not found. Please run 'npm run build' first."
    exit 1
fi

if [ ! -d "sellerkhoj-dist" ]; then
    echo "❌ SellerKhoj dist folder not found. Please create it with your dist files."
    exit 1
fi

echo "✅ Prerequisites check passed!"

# Deploy TechSandhya
echo ""
echo "🌐 Deploying TechSandhya main project..."
chmod +x techsandhya-deploy.sh
./techsandhya-deploy.sh

# Deploy SellerKhoj
echo ""
echo "🌐 Deploying SellerKhoj subdomain..."
chmod +x sellerkhoj-deploy.sh
./sellerkhoj-deploy.sh

echo ""
echo "🎉 Deployment completed!"
echo ""
echo "📋 Next steps:"
echo "1. Configure Route 53 DNS records (see DEPLOYMENT_GUIDE.md)"
echo "2. Set up EC2 web server (see DEPLOYMENT_GUIDE.md)"
echo "3. Update GoDaddy nameservers to AWS nameservers"
echo ""
echo "🔗 S3 Buckets created:"
echo "   - techsandhya-website"
echo "   - sellerkhoj-website"
echo ""
echo "📚 For detailed instructions, see DEPLOYMENT_GUIDE.md"

