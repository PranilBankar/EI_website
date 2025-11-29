# Deploy to Netlify - Engineering India RBU

## Quick Deploy (Easiest Method)

### Option 1: Drag and Drop (No CLI Required)

1. **Go to Netlify:** https://app.netlify.com
2. **Sign up/Login** (use GitHub, GitLab, or Email)
3. **Drag your entire project folder** to the Netlify dashboard
4. **Done!** Your site will be live in seconds

### Option 2: Using Netlify CLI

1. **Install Netlify CLI:**
```bash
npm install -g netlify-cli
```

2. **Login to Netlify:**
```bash
netlify login
```

3. **Deploy:**
```bash
netlify deploy --prod
```

4. **When prompted:**
   - Publish directory: `.` (just press Enter)
   - Site will be live at: `https://random-name.netlify.app`

## What's Configured

Your project is now configured with:
- ✅ `netlify.toml` - Configuration file
- ✅ `netlify/functions/contact.js` - Serverless function for contact form
- ✅ All static files (HTML, CSS, JS) will be deployed
- ✅ API endpoint: `/api/contact` automatically works

## Files Structure

```
project/
├── index.html              # Main page
├── styles.css              # Styles
├── script.js               # JavaScript
├── netlify.toml            # Netlify config
└── netlify/
    └── functions/
        └── contact.js      # Contact form API
```

## Testing Locally (Optional)

```bash
# Install Netlify CLI
npm install -g netlify-cli

# Test locally with functions
netlify dev
```

Visit: http://localhost:8888

## Deployment Commands

```bash
# Deploy to draft (preview)
netlify deploy

# Deploy to production
netlify deploy --prod

# Open site in browser
netlify open:site
```

## After Deployment

Your site will be available at:
- Production URL: `https://your-site-name.netlify.app`
- You can set a custom domain in Netlify dashboard

## Troubleshooting

### If contact form doesn't work:
1. Check Netlify function logs: `netlify functions:list`
2. Verify the function deployed: Check Netlify dashboard > Functions

### If styles don't load:
1. Clear browser cache
2. Check file paths in index.html
3. Redeploy with `netlify deploy --prod`

## Custom Domain (Optional)

1. Go to Netlify dashboard
2. Click on your site
3. Go to "Domain settings"
4. Add your custom domain
5. Follow DNS instructions

## Environment Variables (If Needed Later)

1. Go to Netlify dashboard
2. Site settings > Build & deploy > Environment
3. Add variables like API keys

## Success!

Your website is now deployed to Netlify with:
- ✅ Instant global CDN
- ✅ Free SSL certificate
- ✅ Automatic deployments
- ✅ Serverless functions working
- ✅ No 404 errors!

**This is 100x easier than Vercel for static sites!**
