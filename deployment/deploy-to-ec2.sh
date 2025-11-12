#!/bin/bash

# TechSandhya Vue Project Deployment to EC2
# This script builds the Vue project and uploads it to your EC2 instance

echo "🚀 Starting TechSandhya deployment to EC2..."

# Configuration - UPDATE THESE VALUES
EC2_USER="ec2-user"                    # Change if using ubuntu user
EC2_HOST=""                            # Your EC2 instance IP or domain (e.g., 54.123.45.67 or ec2-54-123-45-67.compute-1.amazonaws.com)
EC2_KEY=""                             # Path to your .pem key file (e.g., ~/.ssh/webserver1-key.pem)
EC2_WEB_DIR="/var/www/techsandhya"     # Web directory on EC2

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if configuration is set
if [ -z "$EC2_HOST" ] || [ -z "$EC2_KEY" ]; then
    echo -e "${RED}❌ Error: Please update EC2_HOST and EC2_KEY in the script${NC}"
    echo "Edit deployment/deploy-to-ec2.sh and set:"
    echo "  - EC2_HOST: Your EC2 instance IP or domain"
    echo "  - EC2_KEY: Path to your .pem key file"
    exit 1
fi

# Check if key file exists
if [ ! -f "$EC2_KEY" ]; then
    echo -e "${RED}❌ Error: Key file not found: $EC2_KEY${NC}"
    exit 1
fi

# Step 1: Build Vue project
echo -e "${YELLOW}📦 Step 1: Building Vue project...${NC}"
cd vue-project

if [ ! -f "package.json" ]; then
    echo -e "${RED}❌ Error: package.json not found. Are you in the correct directory?${NC}"
    exit 1
fi

# Install dependencies if node_modules doesn't exist
if [ ! -d "node_modules" ]; then
    echo "Installing dependencies..."
    npm install
fi

# Build the project
echo "Building production bundle..."
npm run build

if [ ! -d "dist" ]; then
    echo -e "${RED}❌ Error: Build failed. dist directory not found.${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Build completed successfully!${NC}"
cd ..

# Step 2: Create temporary directory for upload
echo -e "${YELLOW}📤 Step 2: Preparing files for upload...${NC}"
TEMP_DIR=$(mktemp -d)
cp -r vue-project/dist/* "$TEMP_DIR/"

# Step 3: Upload to EC2
echo -e "${YELLOW}☁️  Step 3: Uploading files to EC2...${NC}"
echo "Connecting to: $EC2_USER@$EC2_HOST"

# Upload files to EC2
scp -i "$EC2_KEY" -r "$TEMP_DIR"/* "$EC2_USER@$EC2_HOST:/tmp/techsandhya-deploy/"

if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Error: Failed to upload files to EC2${NC}"
    rm -rf "$TEMP_DIR"
    exit 1
fi

# Step 4: Move files to web directory on EC2
echo -e "${YELLOW}📁 Step 4: Moving files to web directory on EC2...${NC}"
ssh -i "$EC2_KEY" "$EC2_USER@$EC2_HOST" << EOF
    # Create backup of current deployment
    if [ -d "$EC2_WEB_DIR" ] && [ "\$(ls -A $EC2_WEB_DIR)" ]; then
        echo "Creating backup..."
        sudo cp -r $EC2_WEB_DIR $EC2_WEB_DIR.backup.\$(date +%Y%m%d_%H%M%S)
    fi
    
    # Remove old files
    echo "Removing old files..."
    sudo rm -rf $EC2_WEB_DIR/*
    
    # Copy new files
    echo "Copying new files..."
    sudo cp -r /tmp/techsandhya-deploy/* $EC2_WEB_DIR/
    
    # Set proper permissions
    echo "Setting permissions..."
    sudo chown -R nginx:nginx $EC2_WEB_DIR
    sudo chmod -R 755 $EC2_WEB_DIR
    
    # Clean up temp directory
    rm -rf /tmp/techsandhya-deploy
    
    # Reload Nginx
    echo "Reloading Nginx..."
    sudo nginx -t && sudo systemctl reload nginx
    
    echo "✅ Deployment completed on EC2!"
EOF

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Deployment successful!${NC}"
    echo -e "${GREEN}🌐 Your website should be live at: http://$EC2_HOST${NC}"
else
    echo -e "${RED}❌ Error: Failed to deploy files on EC2${NC}"
    rm -rf "$TEMP_DIR"
    exit 1
fi

# Clean up
rm -rf "$TEMP_DIR"

echo -e "${GREEN}🎉 Deployment completed successfully!${NC}"

