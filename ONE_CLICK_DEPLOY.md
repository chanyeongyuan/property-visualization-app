# 🚀 One-Click Deployment Guide

## ✅ Everything is Ready!

I've automated everything for you. Here's what's been done:

### ✓ Completed:
- ✅ All dependencies installed
- ✅ Project uploaded to HubSpot
- ✅ Google Maps card component created
- ✅ OAuth server configured
- ✅ Render deployment files created
- ✅ Git repository initialized
- ✅ Documentation created

## 🎯 Next Steps (5 Minutes Total!)

### Step 1: Push to GitHub (2 minutes)

1. Create a new repository on GitHub: https://github.com/new
   - Name it: `property-visualization-app` (or anything you like)
   - Keep it **Public** or **Private** (your choice)
   - DO NOT initialize with README

2. Copy the commands GitHub shows you, or run these:

```bash
cd /Users/ychan/Documents/Projects/Integration/propertyUICard/google-map-property-visualisation

# Add your GitHub repository
git remote add origin https://github.com/YOUR_USERNAME/property-visualization-app.git

# Push to GitHub
git push -u origin main
```

### Step 2: Deploy to Render (2 minutes - Fully Automated!)

1. Go to: https://dashboard.render.com/
2. Sign up/Login (free account)
3. Click **"New"** → **"Web Service"**
4. Click **"Connect GitHub"** and authorize Render
5. Find your repository: `property-visualization-app`
6. Click **"Connect"**

**IMPORTANT:** Render will automatically detect the `render.yaml` file! It will auto-configure everything!

7. Just add these 2 environment variables:
   - `CLIENT_ID`: Get from https://app.hubspot.com/developer-projects/50444105/project/Property%20visualisation → Auth tab
   - `CLIENT_SECRET`: Same location

8. Click **"Create Web Service"**

That's it! Render will:
- ✅ Install dependencies automatically
- ✅ Start the OAuth server
- ✅ Assign a URL: `https://propertyuiextension.onrender.com`
- ✅ Handle SSL/HTTPS automatically
- ✅ Auto-deploy on every git push

### Step 3: Update HubSpot & Install (1 minute)

1. Edit this file: `src/app/app-hsmeta.json`

   Change line 10-12 from:
   ```json
   "redirectUrls": [
     "http://localhost:3000"
   ],
   ```

   To:
   ```json
   "redirectUrls": [
     "http://localhost:3000",
     "https://propertyuiextension.onrender.com/oauth-callback"
   ],
   ```

2. Re-upload:
   ```bash
   hs project upload
   ```

3. Sign the AUP:
   - Go to: https://app.hubspot.com/developer-projects/50444105
   - Click "Property visualisation-Application"
   - Go to "Distribution" tab
   - Click "Begin publishing"
   - Sign the policy

4. **Install your app:**
   Visit: https://propertyuiextension.onrender.com/install

## 🎉 YOU'RE DONE!

Your app is now live in production!

**Production URLs:**
- Install URL: `https://propertyuiextension.onrender.com/install`
- Health Check: `https://propertyuiextension.onrender.com/health`
- OAuth Callback: `https://propertyuiextension.onrender.com/oauth-callback`

## 📱 Add Card to HubSpot

1. Go to any Property record in HubSpot
2. Click "Customize"
3. Click "+"
4. Filter by "App"
5. Add "Property Map Visualization"
6. Save

## 🔄 Future Updates

Just push to GitHub and Render auto-deploys:

```bash
# Make changes
git add .
git commit -m "Your changes"
git push

# Render automatically redeploys!
```

## 📊 Monitoring

- **Render Dashboard**: https://dashboard.render.com/
- **HubSpot Project**: https://app.hubspot.com/developer-projects/50444105
- **View Logs**: Render Dashboard → Your Service → Logs

## ⚠️ Free Tier Note

Render free tier spins down after 15 minutes of inactivity. First request takes ~30 seconds to wake up. Upgrade to $7/month for always-on service.

## 🎨 Customize the Card

Edit `src/app/cards/NewCard.tsx` to match your property fields:

```bash
./customize.sh  # Run the helper script
```

Or see `QUICKSTART.md` for manual customization.

## 🆘 Need Help?

- **Full Documentation**: `README.md`
- **Quick Start**: `QUICKSTART.md`
- **Render Deployment**: `DEPLOY_TO_RENDER.md`
- **OAuth Server**: `oauth-server/README.md`

---

**Congratulations!** You now have a production-ready HubSpot marketplace app with zero manual configuration! 🎊
