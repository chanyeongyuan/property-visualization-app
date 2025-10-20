#!/bin/bash

# Property Visualization App - Automated Setup Script
# This script automates the entire setup process

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Helper functions
print_step() {
    echo -e "\n${BLUE}==>${NC} ${GREEN}$1${NC}\n"
}

print_error() {
    echo -e "${RED}ERROR:${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}WARNING:${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

# Check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Banner
echo -e "${GREEN}"
cat << "EOF"
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║      Property Visualization App - Setup Script           ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"

# Step 1: Check prerequisites
print_step "Step 1/7: Checking prerequisites..."

if ! command_exists node; then
    print_error "Node.js is not installed. Please install Node.js v18 or higher."
    exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    print_error "Node.js version must be 18 or higher. Current version: $(node -v)"
    exit 1
fi
print_success "Node.js $(node -v) is installed"

if ! command_exists npm; then
    print_error "npm is not installed. Please install npm."
    exit 1
fi
print_success "npm $(npm -v) is installed"

if ! command_exists hs; then
    print_error "HubSpot CLI is not installed. Installing now..."
    npm install -g @hubspot/cli@latest
    print_success "HubSpot CLI installed"
else
    print_success "HubSpot CLI is installed"
fi

# Step 2: Install HubSpot project dependencies
print_step "Step 2/7: Installing HubSpot project dependencies..."

hs project install-deps
print_success "HubSpot project dependencies installed"

# Step 3: Install OAuth server dependencies
print_step "Step 3/7: Installing OAuth server dependencies..."

cd oauth-server
npm install
cd ..
print_success "OAuth server dependencies installed"

# Step 4: Upload project to HubSpot
print_step "Step 4/7: Uploading project to HubSpot..."

echo -e "${YELLOW}Note: You may need to authenticate with HubSpot if not already logged in.${NC}"
hs project upload

print_success "Project uploaded to HubSpot"

# Step 5: Get app credentials
print_step "Step 5/7: Setting up OAuth server configuration..."

echo -e "${YELLOW}Please follow these steps to get your app credentials:${NC}"
echo "1. Go to your HubSpot account"
echo "2. Navigate to: Development → Projects"
echo "3. Click on 'google-map-property-visualisation'"
echo "4. Click on 'Property visualisation-Application'"
echo "5. Go to the 'Auth' tab"
echo ""
echo -e "${GREEN}Enter your app credentials:${NC}"

read -p "Client ID: " CLIENT_ID
read -p "Client Secret: " CLIENT_SECRET

# Generate random session secret
SESSION_SECRET=$(openssl rand -base64 32 2>/dev/null || cat /dev/urandom | LC_ALL=C tr -dc 'a-zA-Z0-9' | fold -w 32 | head -n 1)

# Create .env file
cat > oauth-server/.env << EOF
# HubSpot App Credentials
CLIENT_ID=$CLIENT_ID
CLIENT_SECRET=$CLIENT_SECRET

# Server Configuration
PORT=3000
SESSION_SECRET=$SESSION_SECRET

# Redirect URI
REDIRECT_URI=http://localhost:3000/oauth-callback
EOF

print_success "OAuth server configured"

# Step 6: Sign AUP
print_step "Step 6/7: Important - Sign the Acceptable Use Policy (AUP)..."

echo -e "${YELLOW}IMPORTANT: You need to sign the HubSpot Acceptable Use Policy.${NC}"
echo ""
echo "Please follow these steps:"
echo "1. Go to your HubSpot account"
echo "2. Navigate to: Development → Projects"
echo "3. Click on 'google-map-property-visualisation'"
echo "4. Click on 'Property visualisation-Application'"
echo "5. Go to the 'Distribution' tab"
echo "6. Click 'Begin publishing'"
echo "7. Review and sign the AUP"
echo ""

read -p "Have you signed the AUP? (y/n): " AUP_SIGNED

if [ "$AUP_SIGNED" != "y" ] && [ "$AUP_SIGNED" != "Y" ]; then
    print_warning "Please sign the AUP before installing the app. You can run './start.sh' after signing."
fi

# Step 7: Installation instructions
print_step "Step 7/7: Setup Complete! 🎉"

echo -e "${GREEN}"
cat << "EOF"
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║                  Setup Complete! ✓                        ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"

echo -e "${GREEN}Next steps:${NC}"
echo ""
echo "1. Start the OAuth server:"
echo -e "   ${BLUE}./start.sh${NC}"
echo ""
echo "2. Install the app in your HubSpot account:"
echo -e "   ${BLUE}http://localhost:3000/install${NC}"
echo ""
echo "3. Add the card to your Property records:"
echo "   - Go to a Property record in HubSpot"
echo "   - Click 'Customize' in the middle column"
echo "   - Add 'Property Map Visualization' card"
echo ""
echo -e "${YELLOW}Important:${NC}"
echo "- Make sure you have a custom object named 'property' (lowercase) in HubSpot"
echo "- Customize the card component to match your property fields"
echo "  Edit: src/app/cards/NewCard.tsx"
echo ""
echo -e "${GREEN}Documentation:${NC}"
echo "- Quick Start: ${BLUE}QUICKSTART.md${NC}"
echo "- Full Docs: ${BLUE}README.md${NC}"
echo "- OAuth Server: ${BLUE}oauth-server/README.md${NC}"
echo ""
