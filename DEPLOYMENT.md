# Deployment Guide - Engineering India RBU Website

## Quick Fix for 404 Error on Vercel

If you're getting a 404 error after deploying to Vercel, follow these steps:

### Solution 1: Deploy as Static Site (Easiest - No Backend)

1. **Update script.js reference in index.html**
   - Change `<script src="script.js"></script>` to use the static version
   - OR use a third-party form service (recommended below)

2. **Redeploy to Vercel**
   ```bash
   vercel --prod
   ```

3. **Setup Contact Form with Web3Forms (Free)**
   - Go to https://web3forms.com
   - Sign up and get your access key
   - Update the contact form in `index.html`:

   ```html
   <form action="https://api.web3forms.com/submit" method="POST" class="contact-form">
       <input type="hidden" name="access_key" value="YOUR_ACCESS_KEY_HERE">
       <div class="form-group">
           <input type="text" name="name" placeholder="Your Name" required>
       </div>
       <div class="form-group">
           <input type="email" name="email" placeholder="Your Email" required>
       </div>
       <div class="form-group">
           <input type="text" name="subject" placeholder="Subject" required>
       </div>
       <div class="form-group">
           <textarea name="message" rows="5" placeholder="Your Message" required></textarea>
       </div>
       <button type="submit" class="submit-button">Send Message</button>
   </form>
   ```

### Solution 2: Fix Vercel Serverless Function

The project now includes `/api/contact.js` which works with Vercel's serverless functions.

**Make sure these files exist:**
- `api/contact.js` ✓
- `vercel.json` ✓

**Redeploy:**
```bash
vercel --prod
```

### Solution 3: Deploy to Netlify (Alternative)

Netlify is simpler for static sites:

1. **Install Netlify CLI:**
   ```bash
   npm install -g netlify-cli
   ```

2. **Deploy:**
   ```bash
   netlify deploy
   ```

3. **For production:**
   ```bash
   netlify deploy --prod
   ```

## Deployment Options Comparison

### Option A: Static Site (No Backend)
**Pros:**
- No server costs
- Faster loading
- Easy to deploy
- No 404 errors

**Cons:**
- Need third-party service for contact form

**Best for:** Quick deployment, minimal maintenance

**Platforms:** Vercel, Netlify, GitHub Pages, Cloudflare Pages

### Option B: With Serverless Functions
**Pros:**
- Custom backend logic
- No third-party dependencies
- Professional setup

**Cons:**
- Slightly more complex
- Need proper configuration

**Best for:** Professional sites, custom requirements

**Platforms:** Vercel, Netlify

## Step-by-Step: Deploy to Vercel (Static)

1. **Make sure you have these files:**
   - index.html
   - styles.css
   - script.js (or script-static.js)
   - vercel.json
   - api/contact.js

2. **Login to Vercel:**
   ```bash
   vercel login
   ```

3. **Deploy:**
   ```bash
   vercel
   ```

4. **Answer the prompts:**
   - Set up and deploy? `Y`
   - Which scope? (Select your account)
   - Link to existing project? `N`
   - Project name? `engineering-india-rbu` (or your choice)
   - Directory? `./`
   - Override settings? `N`

5. **Deploy to production:**
   ```bash
   vercel --prod
   ```

## Step-by-Step: Deploy to Netlify

1. **Create `netlify.toml` in root:**
   ```toml
   [build]
     publish = "."

   [[redirects]]
     from = "/*"
     to = "/index.html"
     status = 200
   ```

2. **Deploy:**
   ```bash
   netlify deploy --prod --dir=.
   ```

## Step-by-Step: Deploy to GitHub Pages

1. **Push code to GitHub**

2. **Go to repository Settings > Pages**

3. **Select branch (usually `main`) and root folder**

4. **Save and wait for deployment**

5. **Your site will be at:** `https://yourusername.github.io/repository-name`

## Troubleshooting

### Issue: 404 Error on Vercel
**Solution:**
- Check that `index.html` is in the root directory
- Verify `vercel.json` is configured correctly
- Try deploying with `--prod` flag
- Check Vercel logs: `vercel logs`

### Issue: Contact Form Not Working
**Solution:**
- Use Web3Forms, FormSpree, or EmailJS
- Or setup the serverless function properly
- Check browser console for errors

### Issue: Images Not Loading
**Solution:**
- Use relative paths: `./images/logo.png`
- Or use full URLs for external images
- Check if images are in the deployed files

### Issue: CSS/JS Not Loading
**Solution:**
- Check file paths in `index.html`
- Ensure files are in root directory
- Clear browser cache

## Free Contact Form Services

### Web3Forms (Recommended)
- URL: https://web3forms.com
- Free tier: 250 submissions/month
- No backend needed
- Easy setup

### FormSpree
- URL: https://formspree.io
- Free tier: 50 submissions/month
- Good documentation

### EmailJS
- URL: https://www.emailjs.com
- Free tier: 200 emails/month
- JavaScript SDK

## Testing Deployment Locally

### Test Static Version:
```bash
# Using Python
python -m http.server 8000

# Using Node.js
npx http-server

# Using PHP
php -S localhost:8000
```

Then visit: http://localhost:8000

### Test with Server:
```bash
npm start
```

Then visit: http://localhost:3000

## Recommended Deployment for Beginners

1. **Use Vercel for hosting** (fastest and free)
2. **Use Web3Forms for contact form** (no backend needed)
3. **Follow these steps:**

```bash
# 1. Login
vercel login

# 2. Deploy
vercel

# 3. Go to production
vercel --prod
```

That's it! Your site will be live at: `https://your-project.vercel.app`

## Need Help?

If you're still getting errors:

1. Check Vercel deployment logs
2. Verify all files are committed to git
3. Try deploying with `--debug` flag: `vercel --debug`
4. Check the browser console for errors
5. Make sure you're in the correct directory when deploying

## Contact Form Alternative (No Service Needed)

If you don't want to use a third-party service, you can use a simple mailto link:

```html
<form id="contact-form" onsubmit="return sendEmail()">
    <!-- form fields -->
</form>

<script>
function sendEmail() {
    const name = document.querySelector('[name="name"]').value;
    const email = document.querySelector('[name="email"]').value;
    const subject = document.querySelector('[name="subject"]').value;
    const message = document.querySelector('[name="message"]').value;

    window.location.href = `mailto:your-email@example.com?subject=${encodeURIComponent(subject)}&body=${encodeURIComponent('Name: ' + name + '\nEmail: ' + email + '\n\n' + message)}`;
    return false;
}
</script>
```

Note: This opens the user's email client, which is not ideal but works without any backend.
