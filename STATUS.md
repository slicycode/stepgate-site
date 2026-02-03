# StepGate Legal Pages - Status Report

**Date:** February 3, 2026  
**Task:** Create GitHub Pages site with privacy policy and terms of service

## ✅ Completed

### 1. HTML Pages Created
All three pages are complete and committed to git:

- **index.html** - Landing page with:
  - App name and tagline "Walk to unlock your apps"
  - Brief description
  - Placeholder App Store link
  - Links to privacy and terms
  - Dark theme (#0a0a0a), mobile-responsive

- **privacy.html** - GDPR-compliant Privacy Policy covering:
  - HealthKit data (read-only, never transmitted)
  - Screen Time API (local only)
  - No user accounts, no cloud storage
  - No ads, no tracking, no analytics
  - RevenueCat for subscriptions (with link to their policy)
  - SQLite local storage
  - No third-party data sharing
  - Children's privacy (9+)
  - Contact: support@stepgate.app
  - Effective date: February 3, 2026

- **terms.html** - Terms of Service covering:
  - App provided "as is"
  - Subscription terms (auto-renewal, App Store cancellation)
  - User responsibilities
  - Health disclaimer
  - Limitation of liability
  - Indemnification
  - Governing law: France
  - Contact: support@stepgate.app

**Design:** All pages share consistent dark theme styling, clean sans-serif fonts, mobile-responsive, professional but readable.

### 2. Git Repository Initialized
- Local git repo created at `/home/clawdbot/stepgate-site`
- All files committed with conventional commit messages
- Branch renamed to `main`
- Remote configured: `https://github.com/slicycode/stepgate-site.git`

### 3. Documentation Created
- **README.md** - Setup instructions
- **deploy.sh** - Automated deployment script (executable)
- **STATUS.md** - This file

## ⏸️ Blocked / Manual Steps Required

### 1. Create GitHub Repository (BLOCKED)
**Issue:** GitHub token lacks `repo:create` permission

**Manual fix required:**
1. Go to https://github.com/new
2. Repository name: `stepgate-site`
3. Description: "Legal pages for StepGate app"
4. Make it **PUBLIC**
5. **Do NOT** initialize with README (already have local files)
6. Click "Create repository"

### 2. Push to GitHub
Once repo is created:
```bash
cd /home/clawdbot/stepgate-site
git push -u origin main
```

### 3. Enable GitHub Pages
```bash
gh api repos/slicycode/stepgate-site/pages -X POST \
  -f source.branch=main \
  -f source.path=/
```
Or via GitHub web UI: Settings → Pages → Source: main branch, / (root)

### 4. Update StepGate ASO Files
The deployment script will handle this, or manually:

**Files to update:**
- `/home/clawdbot/stepgate/aso/app-store-listing-en.md`
- `/home/clawdbot/stepgate/aso/app-store-listing-fr.md`

**URLs to replace:**
- Privacy: `https://slicycode.github.io/stepgate-site/privacy.html`
- Terms: `https://slicycode.github.io/stepgate-site/terms.html`
- Support: `https://slicycode.github.io/stepgate-site/`
- Marketing: `https://slicycode.github.io/stepgate-site/`

### 5. Verify Deployment
Test all URLs return 200:
```bash
curl -I https://slicycode.github.io/stepgate-site/
curl -I https://slicycode.github.io/stepgate-site/privacy.html
curl -I https://slicycode.github.io/stepgate-site/terms.html
```

## 🚀 Quick Deployment

Once the repo is created manually on GitHub:

```bash
cd /home/clawdbot/stepgate-site
./deploy.sh
```

This script will:
1. ✅ Push files to GitHub
2. ✅ Enable GitHub Pages
3. ✅ Wait for deployment
4. ✅ Verify pages are live
5. ✅ Update StepGate ASO files
6. ✅ Commit and push ASO changes

## 📝 Future Work (Optional)

### French Localization
The French ASO file (`app-store-listing-fr.md`) currently points to the English legal pages. Consider creating:
- `/fr/privacy.html` - French privacy policy
- `/fr/terms.html` - French terms of service

This is not required for initial launch but may be needed for French market compliance.

### Custom Domain (Optional)
If Jules registers `stepgate.app`:
1. Add CNAME file with domain
2. Configure DNS (A/CNAME records)
3. Update ASO files with custom domain URLs

## 🔗 Final URLs (Once Deployed)

- **Landing:** https://slicycode.github.io/stepgate-site/
- **Privacy:** https://slicycode.github.io/stepgate-site/privacy.html
- **Terms:** https://slicycode.github.io/stepgate-site/terms.html
- **GitHub Repo:** https://github.com/slicycode/stepgate-site

## 📞 Contact

Email referenced in all pages: `support@stepgate.app`  
(Ensure this email is set up and monitored)
