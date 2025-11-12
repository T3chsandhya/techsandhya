#!/bin/bash

# SellerKhoj Subdomain Project Deployment Script
# Subdomain: sellerkhoj.techsandhya.com

echo "🚀 Starting SellerKhoj subdomain deployment..."

# Variables
S3_BUCKET="sellerkhoj-website"
SUBDOMAIN="sellerkhoj.techsandhya.com"
REGION="us-east-1"

# Create S3 bucket if it doesn't exist
echo "📦 Creating S3 bucket..."
aws s3 mb s3://$S3_BUCKET --region $REGION

# Configure S3 bucket for static website hosting
echo "🌐 Configuring S3 bucket for static website hosting..."
aws s3 website s3://$S3_BUCKET --index-document index.html --error-document index.html

# Upload dist files to S3 (assuming dist files are in sellerkhoj-dist folder)
echo "📤 Uploading dist files to S3..."
aws s3 sync sellerkhoj-dist/ s3://$S3_BUCKET --delete

# Set bucket policy for public read access
echo "🔓 Setting bucket policy for public access..."
cat > bucket-policy.json << EOF
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "PublicReadGetObject",
            "Effect": "Allow",
            "Principal": "*",
            "Action": "s3:GetObject",
            "Resource": "arn:aws:s3:::$S3_BUCKET/*"
        }
    ]
}
EOF

aws s3api put-bucket-policy --bucket $S3_BUCKET --policy file://bucket-policy.json

# Clean up
rm bucket-policy.json

echo "✅ SellerKhoj subdomain deployment completed!"
echo "🌐 Website URL: http://$S3_BUCKET.s3-website-$REGION.amazonaws.com"
echo "🔗 S3 Bucket: s3://$S3_BUCKET"
echo "🔗 Subdomain: $SUBDOMAIN"

