# Deploy to Render - Complete Guide

## 🚀 Automated Deployment to Render

Your app is ready to deploy! Follow these simple steps to get it live in production.

## Step 1: Get Your HubSpot App Credentials

1. Go to https://app.hubspot.com/developer-projects/50444105/project/Property%20visualisation
2. Click on "Property visualisation-Application"
3. Go to the **Auth** tab
4. Copy your:
   - **Client ID**
   - **Client Secret**

Keep these handy - you'll need them in Step 3!

## Step 2: Push to GitHub

First, let's get your code on GitHub:

```bash
# Initialize git (if not already done)
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit - Property Visualization HubSpot App"

# Create a new repository on GitHub (go to github.com/new)
# Then connect it:
git remote add origin https://github.com/YOUR_USERNAME/property-visualization-app.git
git branch -M main
git push -u origin main
```

## Step 3: Deploy to Render (5 minutes)

### Option A: One-Click Deploy (Easiest!)

1. Go to [Render Dashboard](https://dashboard.render.com/)
2. Click "New" → "Web Service"
3. Connect your GitHub repository
4. Render will automatically detect the `render.yaml` file!
5. Click "Apply"

### Option B: Manual Setup

1. Go to [Render Dashboard](https://dashboard.render.com/)
2. Click "New" → "Web Service"
3. Connect your GitHub repository
4. Configure:
   - **Name**: `propertyuiextension`
   - **Region**: Oregon (US West)
   - **Branch**: main
   - **Root Directory**: `oauth-server`
   - **Runtime**: Node
   - **Build Command**: `npm install`
   - **Start Command**: `npm start`

5. Add Environment Variables:
   ```
   CLIENT_ID = [paste your Client ID from Step 1]
   CLIENT_SECRET = [paste your Client Secret from Step 1]
   REDIRECT_URI = https://propertyuiextension.onrender.com/oauth-callback
   SESSION_SECRET = [Render will generate this automatically]
   NODE_ENV = production
   PORT = 10000
   ```

6. Click "Create Web Service"

## Step 4: Update HubSpot Redirect URLs

After Render finishes deploying (takes ~5 minutes):

1. Your app will be live at: **https://propertyuiextension.onrender.com**

2. Update `src/app/app-hsmeta.json`:
   ```json
   "redirectUrls": [
     "http://localhost:3000",
     "https://propertyuiextension.onrender.com/oauth-callback"
   ]
   ```

3. Re-upload to HubSpot:
   ```bash
   hs project upload
   ```

## Step 5: Sign the AUP and Install

1. Go to your HubSpot account
2. Navigate to: **Development** → **Projects**
3. Click "Property visualisation"
4. Click "Property visualisation-Application"
5. Go to **Distribution** tab
6. Click **Begin publishing**
7. Sign the Acceptable Use Policy

8. **Install the app:**
   Visit: **https://propertyuiextension.onrender.com/install**

## Step 6: Add Card to Property Records

1. Go to a Property record in HubSpot
2. Click "Customize" in the middle column
3. Click the "+" button
4. Filter by "App"
5. Find "Property Map Visualization"
6. Add it and save

## ✅ You're Done!

Your Property Visualization app is now live in production! 🎉

**Production URLs:**
- OAuth Server: https://propertyuiextension.onrender.com
- Install URL: https://propertyuiextension.onrender.com/install
- Health Check: https://propertyuiextension.onrender.com/health

## 📊 Monitoring

- **Render Dashboard**: https://dashboard.render.com/
- **HubSpot Project**: https://app.hubspot.com/developer-projects/50444105/project/Property%20visualisation
- **Logs**: View in Render dashboard → Your service → Logs tab

## 🔄 Future Updates

To update your app:

```bash
# Make changes to your code
git add .
git commit -m "Your update message"
git push

# Render will automatically redeploy!
```

Then re-upload to HubSpot if you changed any app configuration:
```bash
hs project upload
```

## ⚠️ Important Notes

1. **Free Tier Limitations**:
   - Render free tier spins down after 15 min of inactivity
   - First request after sleep takes ~30 seconds to wake up
   - For always-on service, upgrade to paid tier ($7/month)

2. **Custom Object**:
   - Each HubSpot account must have a custom object named "property"

3. **Customization**:
   - Edit `src/app/cards/NewCard.tsx` to match your property fields
   - See `QUICKSTART.md` for customization guide

## 🆘 Troubleshooting

**Deploy Failed on Render:**
- Check the build logs in Render dashboard
- Verify all environment variables are set correctly

**OAuth Error:**
- Verify CLIENT_ID and CLIENT_SECRET are correct
- Check that REDIRECT_URI matches exactly in both Render and HubSpot

**Card Not Showing:**
- Verify app is installed via the install URL
- Check that custom object is named "property" (lowercase)
- Add card through "Customize" interface

## 📚 Resources

- [Render Documentation](https://render.com/docs)
- [HubSpot Developer Docs](https://developers.hubspot.com/)
- Project README: `README.md`
- Quick Start: `QUICKSTART.md`

---

**Need Help?** Check the troubleshooting section in `README.md` or create an issue on GitHub.
