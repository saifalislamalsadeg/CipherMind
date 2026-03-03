# OpenSea CORS Exploit PoC

## 🔴 Important: Configuration Required!

Before deploying, you MUST update the server URL in `attack-page.html` or use the configuration panel.

## Quick Start

### 1. Install Dependencies
```bash
npm install
```

### 2. Start Server
```bash
node server.js
```

### 3. Access the Attack Page
Open: http://localhost:3000

### 4. View Dashboard
Open: http://localhost:3000/admin

## Deployment to Scaling.io

1. Upload all files to your Scaling.io app
2. The server will automatically use the PORT environment variable
3. Access your app at: https://your-app.osc-fr1.scalingo.io

## How the Attack Works

1. **Victim visits attack page** (appears as NFT airdrop)
2. **Page makes CORS requests** to OpenSea GraphQL API with `credentials: 'include'`
3. **Victim's cookies are sent** because OpenSea reflects the origin with credentials
4. **Data is stolen**: wallet address, profile, NFTs, balances
5. **Data exfiltrated** to attacker server at /steal endpoint
6. **Attacker views data** at /admin dashboard

## Important Notes

- Victim MUST be logged into OpenSea in another tab
- The server URL must be correctly configured
- For live testing, update ATTACKER_SERVER in attack-page.html

## Files

- `server.js` - Attacker server (receives stolen data, serves dashboard)
- `attack-page.html` - Fake NFT airdrop page
- `package.json` - Dependencies
- `README.md` - This file
