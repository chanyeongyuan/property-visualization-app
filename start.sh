#!/bin/bash

# Property Visualization App - Start Script
# This script starts the OAuth server and provides installation instructions

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Helper functions
print_error() {
    echo -e "${RED}ERROR:${NC} $1"
}

print_info() {
    echo -e "${BLUE}INFO:${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

# Banner
echo -e "${GREEN}"
cat << "EOF"
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║      Property Visualization App - OAuth Server           ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"

# Check if .env exists
if [ ! -f "oauth-server/.env" ]; then
    print_error "OAuth server not configured!"
    echo ""
    echo "Please run the setup script first:"
    echo -e "  ${BLUE}./setup.sh${NC}"
    echo ""
    exit 1
fi

print_success "Configuration found"

# Display installation URL
echo ""
echo -e "${GREEN}OAuth Server Starting...${NC}"
echo ""
echo -e "${YELLOW}╔═══════════════════════════════════════════════════════════╗${NC}"
echo -e "${YELLOW}║                                                           ║${NC}"
echo -e "${YELLOW}║  To install the app, visit:                               ║${NC}"
echo -e "${YELLOW}║                                                           ║${NC}"
echo -e "${YELLOW}║  ${GREEN}http://localhost:3000/install${YELLOW}                          ║${NC}"
echo -e "${YELLOW}║                                                           ║${NC}"
echo -e "${YELLOW}╚═══════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}Quick Tips:${NC}"
echo "• Make sure you've signed the AUP in HubSpot"
echo "• The server will keep running - press Ctrl+C to stop"
echo "• Check browser console and server logs for debugging"
echo ""
echo -e "${GREEN}Server starting on port 3000...${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Start the OAuth server
cd oauth-server
npm start
