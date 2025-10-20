# Property Visualization - HubSpot App

A HubSpot marketplace app that visualizes property locations on Google Maps directly within HubSpot property records.

## 📋 Overview

This app adds a custom card to HubSpot's custom "Property" object records that displays:
- Property location on an interactive Google Maps view
- Property details from the CRM record
- Easy-to-use interface within the HubSpot CRM

## 🚀 Features

- **Google Maps Integration**: Visualize property locations using Google Maps Static API
- **Custom Object Support**: Works with HubSpot's custom "Property" object
- **OAuth Authentication**: Secure marketplace-ready OAuth 2.0 implementation
- **Responsive Design**: Built with HubSpot's UI Extensions SDK

## 📦 Project Structure

```
google-map-property-visualisation/
├── src/
│   └── app/
│       ├── app-hsmeta.json          # App configuration
│       └── cards/
│           ├── card-hsmeta.json      # Card configuration
│           ├── NewCard.tsx           # Card component (Google Maps)
│           └── package.json          # Card dependencies
├── oauth-server/
│   ├── index.js                      # OAuth server
│   ├── package.json                  # Server dependencies
│   └── .env.example                  # Environment variables template
└── README.md
```

## 🛠️ Setup Instructions

### Prerequisites

1. **HubSpot CLI** (latest version)
   ```bash
   npm install -g @hubspot/cli@latest
   ```

2. **Node.js** (v18 or higher)

3. **HubSpot Developer Account**

4. **Custom Property Object** in your HubSpot account
   - The custom object must be named "property" (case-sensitive)

### Step 1: Install Project Dependencies

```bash
cd google-map-property-visualisation
hs project install-deps
```

### Step 2: Set Up OAuth Server

The OAuth server handles authentication for your marketplace app.

1. Navigate to the OAuth server directory:
   ```bash
   cd oauth-server
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Create `.env` file from the example:
   ```bash
   cp .env.example .env
   ```

4. Get your app credentials:
   - Upload your project first: `hs project upload` (from the main project directory)
   - Go to HubSpot → Development → Projects
   - Click your project → Click "Property visualisation-Application"
   - Go to the "Auth" tab
   - Copy your `CLIENT_ID` and `CLIENT_SECRET`

5. Update the `.env` file:
   ```env
   CLIENT_ID=your-client-id-here
   CLIENT_SECRET=your-client-secret-here
   PORT=3000
   SESSION_SECRET=generate-a-random-secret-key
   REDIRECT_URI=http://localhost:3000/oauth-callback
   ```

6. Start the OAuth server:
   ```bash
   npm start
   ```

   For development with auto-reload:
   ```bash
   npm run dev
   ```

### Step 3: Upload Project to HubSpot

```bash
cd ..  # Back to project root
hs project upload
```

### Step 4: Sign the Acceptable Use Policy (AUP)

1. Navigate to **Development** → **Projects** in your HubSpot account
2. Click your project name
3. Under "Project Components", click "Property visualisation-Application"
4. Go to the **Distribution** tab
5. Click **Begin publishing**
6. Review and sign the AUP

### Step 5: Install the App

1. Make sure your OAuth server is running (`npm start` in the `oauth-server` directory)
2. Visit `http://localhost:3000/install` in your browser
3. Follow the OAuth flow to install the app in your HubSpot account

### Step 6: Add the Card to Property Records

1. In your HubSpot account, navigate to your custom Property object
2. Open any property record
3. Click "Customize" at the top of the middle column
4. Click the "+" button to add a new card
5. Filter by "App" and find "Property Map Visualization"
6. Add the card and save

## 🔧 Configuration

### Customizing the Card for Your Property Schema

The card component needs to be customized based on your custom Property object's schema. Edit `src/app/cards/NewCard.tsx`:

1. **Update the address field** (line 64):
   ```typescript
   // Replace with your actual address property name
   const address = propertyData.properties?.address || "No address";
   ```

2. **Add property fields to display** (lines 144-152):
   ```typescript
   <CrmPropertyList
     objectTypeId={context.crm.objectTypeId}
     objectId={context.crm.objectId}
     properties={[
       "address",           // Your address field
       "property_name",     // Your property name field
       "property_type",     // Your property type field
       "price",            // Your price field
       // Add more fields as needed
     ]}
   />
   ```

### Google Maps API Key

The Google Maps API key is currently hardcoded in the component (line 16 of `NewCard.tsx`).

**Security Note**: For production use, consider:
- Restricting the API key to specific domains
- Using environment variables
- Implementing server-side proxy for API calls

## 🚀 Deployment to Production

### Deploy OAuth Server

The OAuth server needs to be deployed to a production environment with HTTPS. Options include:

1. **Heroku**:
   ```bash
   # In oauth-server directory
   heroku create your-app-name
   heroku config:set CLIENT_ID=your-client-id
   heroku config:set CLIENT_SECRET=your-client-secret
   heroku config:set REDIRECT_URI=https://your-app-name.herokuapp.com/oauth-callback
   heroku config:set SESSION_SECRET=your-random-secret
   git push heroku main
   ```

2. **Vercel** / **Railway** / **Render**: Follow their Node.js deployment guides

3. **AWS / Google Cloud / Azure**: Deploy as a containerized app

### Update Redirect URLs

After deploying your OAuth server:

1. Edit `src/app/app-hsmeta.json`:
   ```json
   "redirectUrls": [
     "http://localhost:3000/oauth-callback",
     "https://your-production-domain.com/oauth-callback"
   ]
   ```

2. Re-upload the project:
   ```bash
   hs project upload
   ```

### Update Support Information

Edit `src/app/app-hsmeta.json` (lines 30-35):
```json
"support": {
  "supportEmail": "your-email@domain.com",
  "documentationUrl": "https://your-docs-url.com",
  "supportUrl": "https://your-support-url.com",
  "supportPhone": "+1234567890"
}
```

## 📊 Installation Limits

| App Stage | Installation Limit |
|-----------|-------------------|
| Marketplace (unlisted) | 25 accounts |
| Marketplace (listed) | Unlimited |

## 🔒 Security Best Practices

1. **Never commit `.env` files** to version control
2. **Rotate your CLIENT_SECRET** regularly
3. **Use HTTPS** for all production redirect URLs
4. **Implement proper token storage** (use a database instead of in-memory storage for production)
5. **Restrict Google Maps API key** to your domain

## 🐛 Troubleshooting

### OAuth Errors

**Problem**: "Missing authorization code" or OAuth flow fails

**Solution**:
- Ensure OAuth server is running
- Check that redirect URLs match exactly in both `.env` and HubSpot app settings
- Verify CLIENT_ID and CLIENT_SECRET are correct

### Card Not Appearing

**Problem**: Card doesn't show up on property records

**Solution**:
- Verify the custom object is named exactly "property" (lowercase)
- Check that the app is installed in your HubSpot account
- Make sure you've added the card through the "Customize" interface

### Map Not Displaying

**Problem**: Map image doesn't load

**Solution**:
- Verify Google Maps API key is valid
- Check that the API key has Static Maps API enabled
- Ensure `permittedUrls` in `app-hsmeta.json` includes Google Maps domains

## 📚 Resources

- [HubSpot Developer Documentation](https://developers.hubspot.com/)
- [UI Extensions SDK](https://developers.hubspot.com/docs/apps/developer-platform/add-features/ui-extensibility/ui-components/overview)
- [OAuth Quickstart Guide](https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/oauth/oauth-quickstart-guide)
- [Google Maps Static API](https://developers.google.com/maps/documentation/maps-static)

## 📄 License

MIT

## 🤝 Support

For issues or questions:
- Email: support@propertyvisualization.com
- GitHub Issues: [Create an issue](https://github.com/your-username/property-visualization-app/issues)
