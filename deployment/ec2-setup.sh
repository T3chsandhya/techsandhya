#!/bin/bash

# EC2 Web Server Setup Script for TechSandhya and SellerKhoj
# This script should be run on your EC2 instance (webserver1)

echo "🚀 Setting up EC2 web server for TechSandhya projects..."

# Update system
echo "📦 Updating system packages..."
sudo yum update -y

# Install Nginx
echo "🌐 Installing Nginx..."
sudo yum install nginx -y

# Start and enable Nginx
echo "▶️ Starting Nginx service..."
sudo systemctl start nginx
sudo systemctl enable nginx

# Create directories for both projects
echo "📁 Creating project directories..."
sudo mkdir -p /var/www/techsandhya
sudo mkdir -p /var/www/sellerkhoj

# Set permissions
sudo chown -R nginx:nginx /var/www/techsandhya
sudo chown -R nginx:nginx /var/www/sellerkhoj
sudo chmod -R 755 /var/www/techsandhya
sudo chmod -R 755 /var/www/sellerkhoj

# Copy Nginx configurations
echo "⚙️ Configuring Nginx..."
sudo cp nginx-techsandhya.conf /etc/nginx/conf.d/techsandhya.conf
sudo cp nginx-sellerkhoj.conf /etc/nginx/conf.d/sellerkhoj.conf

# Test Nginx configuration
echo "🧪 Testing Nginx configuration..."
sudo nginx -t

# Reload Nginx
echo "🔄 Reloading Nginx..."
sudo systemctl reload nginx

# Configure firewall (if using firewalld)
echo "🔥 Configuring firewall..."
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --permanent --add-service=https
sudo firewall-cmd --reload

echo "✅ EC2 setup completed!"
echo "🌐 Nginx is running and configured for both projects"
echo "📁 Project directories created at:"
echo "   - /var/www/techsandhya (for techsandhya.com)"
echo "   - /var/www/sellerkhoj (for sellerkhoj.techsandhya.com)"

