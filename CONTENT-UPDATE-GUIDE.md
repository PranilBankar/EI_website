# 📝 Complete Content Update Guide
## Engineering India RBU Website

This guide shows you **exactly** where to update each piece of content in `index.html`.

---

## 🔄 Workflow for Making Changes

1. **Edit** files in this folder (using any text editor)
2. **Save** your changes
3. **Test locally** (optional): `netlify dev` → open http://localhost:8888
4. **Deploy**: `netlify deploy --prod`
5. **Done!** Changes are live in 10 seconds

---

## 📋 Content to Update

### 1. Hero Section (Lines 28-42)

**What to change:**
- Main title
- Tagline/subtitle

**Find this in index.html:**
```html
<h1 class="hero-title">ENGINEERING INDIA</h1>
<p class="hero-subtitle">Empowering Engineers, Building Nation</p>
```

**Change to:**
```html
<h1 class="hero-title">ENGINEERING INDIA RBU</h1>
<p class="hero-subtitle">Your Club Tagline Here</p>
```

---

### 2. Statistics Section (Lines 48-64)

**Update the numbers and text:**

```html
<div class="stat-card">
    <h3 class="stat-number">80+</h3>        ← Change number
    <p class="stat-text">Passionate Engineers & Innovators</p>  ← Change text
</div>
```

**Example:**
```html
<h3 class="stat-number">150+</h3>
<p class="stat-text">Active Members</p>
```

Do this for all 3 stat cards.

---

### 3. About Section (Lines 71-101)

**Find:**
```html
<p>Engineering India RBU is a dynamic student-led organization...</p>
```

**Replace with your club description:**
```html
<p>Your club description here. Talk about your mission, vision, and what makes your club special.</p>
<p>Add a second paragraph about your activities and impact.</p>
```

---

### 4. Events Section (Lines 107-158)

**Each event card looks like this:**
```html
<div class="event-card">
    <div class="event-image">
        <img src="https://via.placeholder.com/400x300/4A90E2/FFFFFF?text=Tech+Workshop" alt="Tech Workshop">
    </div>
    <div class="event-content">
        <h3>Tech Workshops</h3>
        <p>Hands-on sessions on latest technologies and tools</p>
    </div>
</div>
```

**How to update:**

1. **Add real images:**
   - Put your event photos in the same folder as index.html
   - Change: `src="https://via.placeholder.com/..."`
   - To: `src="./your-event-photo.jpg"`

2. **Update title and description:**
   ```html
   <h3>Your Event Name</h3>
   <p>Description of your event</p>
   ```

**Example with real image:**
```html
<div class="event-card">
    <div class="event-image">
        <img src="./hackathon-2024.jpg" alt="Hackathon 2024">
    </div>
    <div class="event-content">
        <h3>Code Sprint 2024</h3>
        <p>24-hour coding competition with amazing prizes</p>
    </div>
</div>
```

---

### 5. Timeline Section (Lines 165-209)

**Each timeline item:**
```html
<div class="timeline-item">
    <div class="timeline-date">August 2023</div>
    <div class="timeline-content">
        <h3>Club Established</h3>
        <p>Engineering India RBU was founded...</p>
    </div>
</div>
```

**Update with your actual milestones:**
```html
<div class="timeline-item">
    <div class="timeline-date">January 2024</div>
    <div class="timeline-content">
        <h3>First Tech Fest</h3>
        <p>Successfully organized our inaugural tech festival with 500+ participants</p>
    </div>
</div>
```

Add or remove timeline items as needed.

---

### 6. Team Section (Lines 216-257)

**Each team member card:**
```html
<div class="team-card">
    <div class="team-image">
        <img src="https://via.placeholder.com/300x300/3498db/FFFFFF?text=President" alt="President">
    </div>
    <h3>President Name</h3>
    <p class="team-role">President</p>
</div>
```

**Update with real info:**

1. **Add team member photos:**
   - Save photos in the same folder (e.g., `president.jpg`)
   - Photos should be square (300x300px or larger)

2. **Update the card:**
```html
<div class="team-card">
    <div class="team-image">
        <img src="./president.jpg" alt="John Doe">
    </div>
    <h3>John Doe</h3>
    <p class="team-role">President</p>
</div>
```

**Add more team members:**
Just copy-paste the entire `<div class="team-card">...</div>` block and update the details.

---

### 7. FAQ Section (Lines 264-301)

**Each FAQ item:**
```html
<div class="faq-item">
    <div class="faq-question">
        <h3>How can I join Engineering India RBU?</h3>
        <span class="faq-icon">+</span>
    </div>
    <div class="faq-answer">
        <p>You can join by filling out our membership form...</p>
    </div>
</div>
```

**Update questions and answers:**
```html
<h3>Your Question Here?</h3>
...
<p>Your answer here. Be clear and helpful.</p>
```

Add or remove FAQ items by copying the entire `<div class="faq-item">...</div>` block.

---

### 8. Contact Information (Lines 308-361)

**Find:**
```html
<div class="contact-item">
    <span class="contact-icon">📧</span>
    <div>
        <h4>Email</h4>
        <p>contact@engineeringindia-rbu.com</p>
    </div>
</div>
```

**Update to your real contact info:**
```html
<p>your-actual-email@rbu.edu</p>
<p>+91 9876543210</p>
<p>RBU Campus, Your City, State - Pincode</p>
```

---

### 9. Footer Section (Lines 384-414)

**Update social media links:**

**Find:**
```html
<a href="#" class="social-link">Facebook</a>
<a href="#" class="social-link">Instagram</a>
```

**Change to your actual URLs:**
```html
<a href="https://facebook.com/yourpage" class="social-link">Facebook</a>
<a href="https://instagram.com/yourhandle" class="social-link">Instagram</a>
<a href="https://linkedin.com/company/yourcompany" class="social-link">LinkedIn</a>
```

**Update copyright:**
```html
<p>&copy; 2024 Engineering India RBU. All rights reserved.</p>
```

Change year and name if needed.

---

## 🖼️ How to Add Images

### Step 1: Prepare Images

1. **Team photos**: 300x300px (square), JPG or PNG
2. **Event photos**: 400x300px (landscape), JPG or PNG
3. **Logo**: Save as `favicon.ico` (16x16 or 32x32px)

### Step 2: Add to Project

1. Put images in the **same folder** as `index.html`
2. Or create an `images` folder and put them there

### Step 3: Update HTML

**If images are in root folder:**
```html
<img src="./photo.jpg" alt="Description">
```

**If images are in `images` folder:**
```html
<img src="./images/photo.jpg" alt="Description">
```

---

## 🎨 How to Change Colors

Open `styles.css` and find this at the top (Lines 2-11):

```css
:root {
    --primary-color: #4A90E2;      /* Main blue color */
    --secondary-color: #50E3C2;    /* Teal accent */
    --accent-color: #F5A623;       /* Orange highlights */
    --dark-color: #2C3E50;         /* Dark text */
    --light-color: #ECF0F1;        /* Light backgrounds */
}
```

**Change these color codes** to match your club branding.

**Popular color schemes:**
- **Red & Blue**: `#E74C3C` and `#3498DB`
- **Green & Blue**: `#27AE60` and `#2980B9`
- **Purple & Pink**: `#9B59B6` and `#E91E63`

---

## 📤 Deploy Changes

After making any changes:

```bash
# Save all files, then run:
netlify deploy --prod
```

Your changes will be live in 5-10 seconds!

---

## ✅ Content Update Checklist

Use this checklist to track your progress:

- [ ] Update hero title and subtitle
- [ ] Change statistics numbers
- [ ] Write about section content
- [ ] Add 6 event cards with real images
- [ ] Update timeline with actual milestones
- [ ] Add team member photos and names
- [ ] Update FAQ questions and answers
- [ ] Change contact information (email, phone, location)
- [ ] Add social media links
- [ ] Update footer copyright
- [ ] Add club logo as favicon.ico
- [ ] Change color scheme (optional)
- [ ] Deploy to Netlify
- [ ] Test all links and forms
- [ ] Share with your club!

---

## 🆘 Common Issues

### Images not showing?
- Check file path: `./image.jpg` (with the dot and slash)
- Make sure image is in the same folder as index.html
- Check file name spelling (case-sensitive!)

### Contact form not working?
- Check Netlify dashboard → Functions
- Make sure `/api/contact` is deployed

### Layout broken after changes?
- You might have deleted a closing tag (`</div>`)
- Use a code editor like VS Code to check syntax
- Undo recent changes and try again

### Changes not showing?
- Clear browser cache (Ctrl + F5)
- Check you deployed: `netlify deploy --prod`
- Wait 10-20 seconds for Netlify CDN to update

---

## 💡 Tips

1. **Use a good text editor:**
   - VS Code (recommended): https://code.visualstudio.com
   - Notepad++ (Windows)
   - Sublime Text

2. **Test locally before deploying:**
   ```bash
   netlify dev
   ```
   Open http://localhost:8888

3. **Make small changes:**
   - Update one section at a time
   - Deploy and test
   - Then move to next section

4. **Keep backups:**
   - Copy `index.html` to `index.html.backup` before major changes
   - Or use Git (recommended)

5. **Ask for help:**
   - Check browser console for errors (F12)
   - Google error messages
   - Check Netlify logs

---

## 🎯 Quick Example: Complete Update Flow

Let's say you want to update the president's info:

1. **Open `index.html` in text editor**

2. **Find line ~220** (team section)

3. **Change:**
   ```html
   <img src="https://via.placeholder.com/300x300/3498db/FFFFFF?text=President" alt="President">
   <h3>President Name</h3>
   ```

4. **To:**
   ```html
   <img src="./president-photo.jpg" alt="Rahul Sharma">
   <h3>Rahul Sharma</h3>
   ```

5. **Save file**

6. **Deploy:**
   ```bash
   netlify deploy --prod
   ```

7. **Done!** Check your site in 10 seconds.

---

## 🚀 Ready to Customize!

You now know how to update **everything** on your website. Start with the most important content first (contact info, team members) and work your way through the checklist.

**Good luck! 🎉**
