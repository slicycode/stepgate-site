#!/bin/bash
set -e

echo "🚀 StepGate Legal Pages Deployment Script"
echo "=========================================="

# Step 1: Verify we're in the right directory
if [ ! -f "index.html" ]; then
    echo "❌ Error: Run this script from /home/clawdbot/stepgate-site"
    exit 1
fi

echo "✅ In stepgate-site directory"

# Step 2: Check if repo exists on GitHub
echo ""
echo "📡 Checking if GitHub repo exists..."
if gh repo view slicycode/stepgate-site &>/dev/null; then
    echo "✅ Repo exists"
else
    echo "❌ Repo doesn't exist yet"
    echo ""
    echo "🔧 MANUAL STEP REQUIRED:"
    echo "   1. Go to https://github.com/new"
    echo "   2. Repository name: stepgate-site"
    echo "   3. Description: Legal pages for StepGate app"
    echo "   4. Make it PUBLIC"
    echo "   5. DON'T initialize with README"
    echo "   6. Click 'Create repository'"
    echo ""
    read -p "Press Enter once you've created the repo..."
fi

# Step 3: Push to GitHub
echo ""
echo "📤 Pushing to GitHub..."
git push -u origin main
echo "✅ Pushed to GitHub"

# Step 4: Enable GitHub Pages
echo ""
echo "🌐 Enabling GitHub Pages..."
if gh api repos/slicycode/stepgate-site/pages -X POST \
    -f source.branch=main \
    -f source.path=/ &>/dev/null; then
    echo "✅ GitHub Pages enabled"
else
    echo "⚠️  Pages might already be enabled or needs manual setup"
    echo "   Go to: https://github.com/slicycode/stepgate-site/settings/pages"
    echo "   Set: Deploy from branch 'main' / (root)"
fi

# Step 5: Wait for deployment
echo ""
echo "⏳ Waiting for GitHub Pages to deploy (this takes ~1 minute)..."
sleep 60

# Step 6: Verify pages are live
echo ""
echo "🔍 Verifying pages are live..."

PAGES_URL="https://slicycode.github.io/stepgate-site"

for page in "" "/privacy.html" "/terms.html"; do
    URL="${PAGES_URL}${page}"
    if curl -s -o /dev/null -w "%{http_code}" "$URL" | grep -q "200"; then
        echo "✅ $URL"
    else
        echo "❌ $URL (might still be deploying)"
    fi
done

# Step 7: Update StepGate ASO files
echo ""
echo "📝 Updating StepGate ASO files..."
cd /home/clawdbot/stepgate

# Update English version
sed -i 's|https://stepgate\.app/support|https://slicycode.github.io/stepgate-site/|g' aso/app-store-listing-en.md
sed -i 's|https://stepgate\.app/privacy|https://slicycode.github.io/stepgate-site/privacy.html|g' aso/app-store-listing-en.md
sed -i 's|https://stepgate\.app/terms|https://slicycode.github.io/stepgate-site/terms.html|g' aso/app-store-listing-en.md
sed -i 's|https://stepgate\.app$|https://slicycode.github.io/stepgate-site/|g' aso/app-store-listing-en.md

# Update French version (note: pages are in English only for now)
sed -i 's|https://stepgate\.app/fr/support|https://slicycode.github.io/stepgate-site/|g' aso/app-store-listing-fr.md
sed -i 's|https://stepgate\.app/fr/privacy|https://slicycode.github.io/stepgate-site/privacy.html|g' aso/app-store-listing-fr.md
sed -i 's|https://stepgate\.app/fr/terms|https://slicycode.github.io/stepgate-site/terms.html|g' aso/app-store-listing-fr.md
sed -i 's|https://stepgate\.app/fr|https://slicycode.github.io/stepgate-site/|g' aso/app-store-listing-fr.md

echo "✅ ASO files updated"

# Step 8: Commit ASO changes
echo ""
echo "💾 Committing ASO changes..."
git add aso/app-store-listing-en.md aso/app-store-listing-fr.md
git commit -m "docs: update legal page URLs to GitHub Pages"
git push origin main

echo ""
echo "🎉 DEPLOYMENT COMPLETE!"
echo ""
echo "📋 Next Steps:"
echo "   1. Verify pages at: $PAGES_URL"
echo "   2. Test all links in App Store Connect"
echo "   3. (Future) Create French versions of privacy/terms pages"
echo ""
