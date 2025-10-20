#!/bin/bash

# Property Visualization App - Deployment Script
# This script helps deploy the OAuth server to production

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${GREEN}"
cat << "EOF"
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║      Property Visualization - Deployment Helper          ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"

echo ""
echo -e "${BLUE}Choose your deployment platform:${NC}"
echo ""
echo "1) Heroku"
echo "2) Railway"
echo "3) Render"
echo "4) Manual deployment instructions"
echo ""
read -p "Enter your choice (1-4): " PLATFORM_CHOICE

case $PLATFORM_CHOICE in
    1)
        echo ""
        echo -e "${GREEN}Deploying to Heroku...${NC}"
        echo ""

        # Check if heroku CLI is installed
        if ! command -v heroku &> /dev/null; then
            echo -e "${RED}Heroku CLI is not installed.${NC}"
            echo "Install it from: https://devcenter.heroku.com/articles/heroku-cli"
            exit 1
        fi

        read -p "Enter your app name (e.g., property-viz-oauth): " APP_NAME

        # Load environment variables
        source oauth-server/.env

        echo ""
        echo "Creating Heroku app..."
        heroku create $APP_NAME

        echo ""
        echo "Setting environment variables..."
        heroku config:set CLIENT_ID=$CLIENT_ID -a $APP_NAME
        heroku config:set CLIENT_SECRET=$CLIENT_SECRET -a $APP_NAME
        heroku config:set REDIRECT_URI=https://$APP_NAME.herokuapp.com/oauth-callback -a $APP_NAME
        heroku config:set SESSION_SECRET=$SESSION_SECRET -a $APP_NAME
        heroku config:set NODE_ENV=production -a $APP_NAME

        echo ""
        echo "Deploying..."

        # Initialize git if not already initialized
        if [ ! -d ".git" ]; then
            git init
            git add .
            git commit -m "Initial commit"
        fi

        heroku git:remote -a $APP_NAME
        git subtree push --prefix oauth-server heroku main

        echo ""
        echo -e "${GREEN}✓ Deployment complete!${NC}"
        echo ""
        echo -e "${YELLOW}Next steps:${NC}"
        echo "1. Update your app's redirect URLs in HubSpot:"
        echo -e "   Add: ${BLUE}https://$APP_NAME.herokuapp.com/oauth-callback${NC}"
        echo ""
        echo "2. Edit src/app/app-hsmeta.json and add to redirectUrls:"
        echo -e "   ${BLUE}\"https://$APP_NAME.herokuapp.com/oauth-callback\"${NC}"
        echo ""
        echo "3. Re-upload your project:"
        echo -e "   ${BLUE}hs project upload${NC}"
        echo ""
        echo "4. Your production app URL:"
        echo -e "   ${GREEN}https://$APP_NAME.herokuapp.com${NC}"
        ;;

    2)
        echo ""
        echo -e "${YELLOW}Railway Deployment Instructions:${NC}"
        echo ""
        echo "1. Go to https://railway.app/"
        echo "2. Click 'Start a New Project'"
        echo "3. Choose 'Deploy from GitHub repo'"
        echo "4. Connect your repository"
        echo "5. Add these environment variables in Railway dashboard:"
        echo ""
        echo "   CLIENT_ID=your-client-id"
        echo "   CLIENT_SECRET=your-client-secret"
        echo "   REDIRECT_URI=https://your-railway-url.railway.app/oauth-callback"
        echo "   SESSION_SECRET=your-random-secret"
        echo "   NODE_ENV=production"
        echo ""
        echo "6. Railway will auto-deploy from your oauth-server directory"
        echo ""
        echo "7. Update HubSpot app redirect URLs with your Railway URL"
        ;;

    3)
        echo ""
        echo -e "${YELLOW}Render Deployment Instructions:${NC}"
        echo ""
        echo "1. Go to https://render.com/"
        echo "2. Click 'New' → 'Web Service'"
        echo "3. Connect your GitHub repository"
        echo "4. Configure:"
        echo "   - Root Directory: oauth-server"
        echo "   - Build Command: npm install"
        echo "   - Start Command: npm start"
        echo ""
        echo "5. Add environment variables:"
        echo "   CLIENT_ID, CLIENT_SECRET, REDIRECT_URI, SESSION_SECRET"
        echo ""
        echo "6. Deploy and update HubSpot redirect URLs"
        ;;

    4)
        echo ""
        echo -e "${YELLOW}Manual Deployment Instructions:${NC}"
        echo ""
        echo "1. Choose a hosting provider (AWS, GCP, Azure, DigitalOcean, etc.)"
        echo ""
        echo "2. Set up a Node.js server with these requirements:"
        echo "   - Node.js 18+"
        echo "   - HTTPS enabled"
        echo "   - Environment variables configured"
        echo ""
        echo "3. Deploy the oauth-server directory"
        echo ""
        echo "4. Set these environment variables:"
        echo "   - CLIENT_ID"
        echo "   - CLIENT_SECRET"
        echo "   - REDIRECT_URI (must use HTTPS)"
        echo "   - SESSION_SECRET"
        echo "   - NODE_ENV=production"
        echo ""
        echo "5. Update HubSpot app configuration:"
        echo "   - Add production redirect URL"
        echo "   - Re-upload project"
        echo ""
        echo "For detailed instructions, see oauth-server/README.md"
        ;;

    *)
        echo -e "${RED}Invalid choice${NC}"
        exit 1
        ;;
esac

echo ""
