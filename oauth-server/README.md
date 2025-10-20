# OAuth Server for Property Visualization App

This is the OAuth 2.0 server for the Property Visualization HubSpot marketplace app.

## 🚀 Quick Start (Local Development)

1. **Install dependencies**:
   ```bash
   npm install
   ```

2. **Configure environment**:
   ```bash
   cp .env.example .env
   # Edit .env with your HubSpot app credentials
   ```

3. **Start the server**:
   ```bash
   npm start
   ```

4. **Install the app**:
   - Visit http://localhost:3000/install
   - Follow the OAuth flow

## 📝 Environment Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `CLIENT_ID` | HubSpot app client ID | `xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx` |
| `CLIENT_SECRET` | HubSpot app client secret | `xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx` |
| `PORT` | Server port | `3000` |
| `SESSION_SECRET` | Random secret for sessions | `my-random-secret` |
| `REDIRECT_URI` | OAuth callback URL | `http://localhost:3000/oauth-callback` |

## 🌐 Deployment to Production

### Option 1: Heroku

```bash
# Create Heroku app
heroku create property-viz-oauth

# Set environment variables
heroku config:set CLIENT_ID=your-client-id
heroku config:set CLIENT_SECRET=your-client-secret
heroku config:set REDIRECT_URI=https://property-viz-oauth.herokuapp.com/oauth-callback
heroku config:set SESSION_SECRET=your-random-secret
heroku config:set NODE_ENV=production

# Deploy
git init
git add .
git commit -m "Initial commit"
heroku git:remote -a property-viz-oauth
git push heroku main
```

### Option 2: Railway

1. Create a new project on [Railway](https://railway.app/)
2. Connect your GitHub repository
3. Add environment variables in Railway dashboard
4. Deploy automatically

### Option 3: Vercel

Create `vercel.json`:
```json
{
  "version": 2,
  "builds": [
    {
      "src": "index.js",
      "use": "@vercel/node"
    }
  ],
  "routes": [
    {
      "src": "/(.*)",
      "dest": "index.js"
    }
  ]
}
```

Deploy:
```bash
vercel --prod
```

## 🔒 Production Considerations

### Security
- [ ] Use HTTPS for all redirect URLs
- [ ] Store tokens in a secure database (not in-memory)
- [ ] Rotate CLIENT_SECRET regularly
- [ ] Use environment variables for all secrets
- [ ] Enable rate limiting
- [ ] Add request logging

### Database Integration

For production, replace the in-memory token store with a database:

**Example with MongoDB**:
```javascript
const MongoClient = require('mongodb').MongoClient;
const client = new MongoClient(process.env.MONGODB_URI);

// Store tokens
await client.db().collection('tokens').insertOne({
  portalId: portalId,
  accessToken: access_token,
  refreshToken: refresh_token,
  expiresAt: Date.now() + (expires_in * 1000)
});

// Retrieve tokens
const tokens = await client.db().collection('tokens').findOne({ portalId });
```

### Monitoring

Add monitoring and logging:
```bash
npm install winston
```

```javascript
const winston = require('winston');
const logger = winston.createLogger({
  level: 'info',
  format: winston.format.json(),
  transports: [
    new winston.transports.File({ filename: 'error.log', level: 'error' }),
    new winston.transports.File({ filename: 'combined.log' })
  ]
});
```

## 📡 API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/` | GET | Home page |
| `/install` | GET | Initiates OAuth flow |
| `/oauth-callback` | GET | OAuth callback handler |
| `/refresh-token` | POST | Refreshes access token |
| `/health` | GET | Health check |

## 🐛 Troubleshooting

### Issue: "Missing authorization code"
- Check that REDIRECT_URI matches exactly in HubSpot app settings
- Verify CLIENT_ID is correct

### Issue: "Invalid client credentials"
- Double-check CLIENT_ID and CLIENT_SECRET
- Ensure you copied them correctly from HubSpot

### Issue: Tokens not persisting
- This is expected in development (in-memory storage)
- For production, implement database storage

## 📚 Resources

- [HubSpot OAuth Guide](https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/oauth/working-with-oauth)
- [OAuth 2.0 Specification](https://oauth.net/2/)
- [Express.js Documentation](https://expressjs.com/)
