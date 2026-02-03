# StepGate Legal Pages

Static site for StepGate app legal pages (Privacy Policy, Terms of Service).

## Setup Instructions

The HTML files are ready. To deploy:

1. **Create the repo on GitHub** (requires web interface or token with repo:create scope):
   - Go to https://github.com/new
   - Repository name: `stepgate-site`
   - Description: Legal pages for StepGate app
   - Public repository
   - Don't initialize with README
   - Create repository

2. **Push the files**:
   ```bash
   cd /home/clawdbot/stepgate-site
   git push -u origin main
   ```

3. **Enable GitHub Pages**:
   ```bash
   gh api repos/slicycode/stepgate-site/pages -X POST -f source.branch=main -f source.path=/
   ```
   
   Or via Settings → Pages → Source: Deploy from branch (main, /)

4. **Site will be live at**: https://slicycode.github.io/stepgate-site/

## Pages

- **index.html** - Landing page
- **privacy.html** - Privacy Policy (GDPR-compliant, no data collection)
- **terms.html** - Terms of Service (France governing law)

All pages share a dark theme (#0a0a0a) and are mobile-responsive.
