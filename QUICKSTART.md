# Quick Start Guide

Get your Property Visualization app up and running in 15 minutes!

## ⚡ Prerequisites Checklist

- [ ] Node.js v18+ installed
- [ ] HubSpot CLI installed (`npm install -g @hubspot/cli@latest`)
- [ ] HubSpot Developer Account
- [ ] Custom "Property" object created in HubSpot

## 🚀 Quick Setup (5 Steps)

### 1. Install Dependencies (2 min)

```bash
# Install HubSpot project dependencies
hs project install-deps

# Install OAuth server dependencies
cd oauth-server
npm install
cd ..
```

### 2. Upload to HubSpot (1 min)

```bash
# Make sure you're authenticated
hs auth

# Upload the project
hs project upload
```

### 3. Get Your App Credentials (2 min)

1. Go to https://app.hubspot.com/
2. Navigate to **Development** → **Projects**
3. Click "google-map-property-visualisation"
4. Click "Property visualisation-Application"
5. Go to the **Auth** tab
6. Copy your `Client ID` and `Client secret`

### 4. Configure OAuth Server (3 min)

```bash
cd oauth-server

# Create .env file
cp .env.example .env

# Edit .env with your credentials
# Replace YOUR_CLIENT_ID and YOUR_CLIENT_SECRET
nano .env  # or use your preferred editor
```

Your `.env` should look like:
```env
CLIENT_ID=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
CLIENT_SECRET=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
PORT=3000
SESSION_SECRET=my-random-secret-key-12345
REDIRECT_URI=http://localhost:3000/oauth-callback
```

### 5. Start & Install (2 min)

```bash
# Start the OAuth server (in oauth-server directory)
npm start

# In a new terminal, open your browser to:
# http://localhost:3000/install
```

Click through the OAuth flow to install the app!

## ✅ Verify Installation

1. Go to your HubSpot account
2. Navigate to your custom Property object
3. Open any property record
4. Click **Customize** (top of middle column)
5. Click the **+** button
6. Filter by "App"
7. Find "Property Map Visualization"
8. Add it and click **Save**

You should now see the Google Maps card on your property records!

## 🎨 Customize for Your Property Schema

Edit `src/app/cards/NewCard.tsx` to match your property object's fields:

### Update Address Field (Line 64):
```typescript
// Replace "address" with your actual address property name
const address = propertyData.properties?.your_address_field || "No address";
```

### Add Property Fields to Display (Lines 144-152):
```typescript
<CrmPropertyList
  objectTypeId={context.crm.objectTypeId}
  objectId={context.crm.objectId}
  properties={[
    "address",           // Your address field name
    "property_name",     // Your property name field
    "property_type",     // Your property type field
    "price",            // Your price field
    "square_feet",      // Your size field
    // Add more as needed
  ]}
/>
```

### Re-upload After Changes:
```bash
hs project upload
```

Refresh your HubSpot page to see the updates!

## 🐛 Common Issues

### Issue: "OAuth error - invalid client_id"
**Fix**: Double-check your CLIENT_ID and CLIENT_SECRET in `.env`

### Issue: "Card not appearing"
**Fix**:
- Verify custom object is named exactly "property" (lowercase)
- Make sure app is installed via http://localhost:3000/install
- Add card through "Customize" interface

### Issue: "Map not loading"
**Fix**:
- Verify Google Maps API key is valid
- Check that Static Maps API is enabled in Google Cloud Console
- Ensure you haven't exceeded API quota

## 📝 Next Steps

- [ ] Customize the card component for your property fields
- [ ] Add more property data to the map display
- [ ] Deploy OAuth server to production (see README.md)
- [ ] Update support information in `app-hsmeta.json`
- [ ] Add production redirect URLs
- [ ] Test in multiple HubSpot accounts

## 💡 Pro Tips

1. **Development Mode**: Use `hs project dev` for faster iteration during development
2. **View Logs**: Check browser console and OAuth server logs for debugging
3. **Test Data**: Create test property records with real addresses to see the map in action
4. **API Key Security**: For production, consider proxying Google Maps requests through your server

## 📚 Full Documentation

See [README.md](./README.md) for complete documentation, deployment guides, and advanced configuration.

## 🆘 Need Help?

- Check the [README.md](./README.md) troubleshooting section
- Review [HubSpot Developer Docs](https://developers.hubspot.com/)
- Create an issue on GitHub

Happy building! 🎉
