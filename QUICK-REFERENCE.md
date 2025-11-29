# ⚡ Quick Reference Cheat Sheet

## 🔄 Making Changes (3 Steps)

```bash
# 1. Edit files (index.html, styles.css, etc.)
# 2. Save changes
# 3. Deploy:
netlify deploy --prod
```

**That's it!** Changes live in 10 seconds.

---

## 🌐 Change Subdomain

1. Go to: https://app.netlify.com
2. Click your site
3. Site settings → Change site name
4. Enter: `engineeringindia-rbu`
5. Save ✅

New URL: `https://engineeringindia-rbu.netlify.app`

---

## 📝 What to Edit & Where

| Content | File | Lines |
|---------|------|-------|
| Title & tagline | index.html | 31, 35 |
| Statistics | index.html | 48-64 |
| About section | index.html | 75-85 |
| Events | index.html | 107-158 |
| Timeline | index.html | 165-209 |
| Team members | index.html | 216-257 |
| FAQ | index.html | 264-301 |
| Contact info | index.html | 340, 347, 354 |
| Social links | index.html | 359-366 |
| Colors | styles.css | 2-11 |

---

## 🖼️ Add Images

1. Save image in project folder (same as index.html)
2. Update HTML:
   ```html
   <img src="./your-image.jpg" alt="Description">
   ```
3. Deploy: `netlify deploy --prod`

**Image sizes:**
- Team photos: 300x300px (square)
- Event photos: 400x300px (landscape)
- Logo: 32x32px or 64x64px

---

## 🎨 Change Colors

Edit `styles.css` lines 2-11:

```css
:root {
    --primary-color: #4A90E2;    /* Change this */
    --secondary-color: #50E3C2;  /* And this */
    --accent-color: #F5A623;     /* And this */
}
```

---

## 🧪 Test Locally

```bash
netlify dev
```

Open: http://localhost:8888

---

## 🚀 Deploy Commands

```bash
# Deploy to production
netlify deploy --prod

# Test deployment (draft)
netlify deploy

# Check status
netlify status

# View site
netlify open:site
```

---

## 📂 Important Files

- `index.html` - Main website content
- `styles.css` - All styling and colors
- `script.js` - Interactive features
- `netlify.toml` - Deployment config
- `CONTENT-UPDATE-GUIDE.md` - Detailed instructions

---

## ✅ Quick Checklist

- [ ] Change subdomain to `engineeringindia-rbu`
- [ ] Update contact info (email, phone, address)
- [ ] Add team member photos and names
- [ ] Update events with real images
- [ ] Write about section
- [ ] Update timeline
- [ ] Add social media links
- [ ] Change colors to match branding
- [ ] Test contact form
- [ ] Deploy and share!

---

## 🆘 Help

**Read detailed guide:**
```
CONTENT-UPDATE-GUIDE.md
```

**Deploy issues?**
```bash
netlify logs
```

**Contact form not working?**
Check Netlify dashboard → Functions

---

**You're all set! Start editing and deploy! 🚀**
