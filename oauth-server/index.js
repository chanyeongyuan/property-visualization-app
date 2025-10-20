require('dotenv').config();
const express = require('express');
const session = require('express-session');
const axios = require('axios');

const app = express();
const PORT = process.env.PORT || 3000;

// Session configuration
app.use(session({
  secret: process.env.SESSION_SECRET || 'your-secret-key',
  resave: false,
  saveUninitialized: true,
  cookie: { secure: process.env.NODE_ENV === 'production' }
}));

// HubSpot OAuth configuration
const CLIENT_ID = process.env.CLIENT_ID;
const CLIENT_SECRET = process.env.CLIENT_SECRET;
const REDIRECT_URI = process.env.REDIRECT_URI || `http://localhost:${PORT}/oauth-callback`;
const SCOPES = 'crm.objects.custom.read';

// Store tokens in memory (use a database in production)
const tokensStore = new Map();

// Home page
app.get('/', (req, res) => {
  res.send(`
    <h1>Property Visualization OAuth Server</h1>
    <p>OAuth server is running for the HubSpot Property Visualization app.</p>
    <p><a href="/install">Install App</a></p>
    ${req.session.userId ? `<p>Logged in as User ID: ${req.session.userId}</p>` : ''}
  `);
});

// Install route - initiates OAuth flow
app.get('/install', (req, res) => {
  const authUrl =
    'https://app.hubspot.com/oauth/authorize' +
    `?client_id=${encodeURIComponent(CLIENT_ID)}` +
    `&scope=${encodeURIComponent(SCOPES)}` +
    `&redirect_uri=${encodeURIComponent(REDIRECT_URI)}`;

  res.redirect(authUrl);
});

// OAuth callback route
app.get('/oauth-callback', async (req, res) => {
  const authCode = req.query.code;

  if (!authCode) {
    return res.status(400).send('Missing authorization code');
  }

  try {
    // Exchange authorization code for access token
    const tokenResponse = await axios.post(
      'https://api.hubapi.com/oauth/v1/token',
      new URLSearchParams({
        grant_type: 'authorization_code',
        client_id: CLIENT_ID,
        client_secret: CLIENT_SECRET,
        redirect_uri: REDIRECT_URI,
        code: authCode
      }),
      {
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded'
        }
      }
    );

    const { access_token, refresh_token, expires_in } = tokenResponse.data;

    // Get account info
    const accountInfo = await axios.get('https://api.hubapi.com/oauth/v1/access-tokens/' + access_token);
    const portalId = accountInfo.data.hub_id;

    // Store tokens (use a database in production)
    tokensStore.set(portalId, {
      accessToken: access_token,
      refreshToken: refresh_token,
      expiresAt: Date.now() + (expires_in * 1000)
    });

    req.session.userId = portalId;

    res.send(`
      <h1>Installation Successful!</h1>
      <p>Your Property Visualization app has been installed.</p>
      <p>Portal ID: ${portalId}</p>
      <p>You can now close this window and use the app in your HubSpot account.</p>
      <p><a href="/">Back to Home</a></p>
    `);
  } catch (error) {
    console.error('Error exchanging code for token:', error.response?.data || error.message);
    res.status(500).send('Error during OAuth flow: ' + (error.response?.data?.message || error.message));
  }
});

// Refresh token endpoint
app.post('/refresh-token', async (req, res) => {
  const portalId = req.body.portalId;
  const tokens = tokensStore.get(portalId);

  if (!tokens || !tokens.refreshToken) {
    return res.status(401).json({ error: 'No refresh token found' });
  }

  try {
    const tokenResponse = await axios.post(
      'https://api.hubapi.com/oauth/v1/token',
      new URLSearchParams({
        grant_type: 'refresh_token',
        client_id: CLIENT_ID,
        client_secret: CLIENT_SECRET,
        redirect_uri: REDIRECT_URI,
        refresh_token: tokens.refreshToken
      }),
      {
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded'
        }
      }
    );

    const { access_token, refresh_token, expires_in } = tokenResponse.data;

    // Update stored tokens
    tokensStore.set(portalId, {
      accessToken: access_token,
      refreshToken: refresh_token,
      expiresAt: Date.now() + (expires_in * 1000)
    });

    res.json({ success: true });
  } catch (error) {
    console.error('Error refreshing token:', error.response?.data || error.message);
    res.status(500).json({ error: 'Failed to refresh token' });
  }
});

// Health check
app.get('/health', (req, res) => {
  res.json({ status: 'healthy', timestamp: new Date().toISOString() });
});

app.listen(PORT, () => {
  console.log(`OAuth server running on http://localhost:${PORT}`);
  console.log(`Redirect URI: ${REDIRECT_URI}`);
  console.log(`\nTo install the app, visit: http://localhost:${PORT}/install`);
});
