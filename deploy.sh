#!/bin/bash

# Check if a remote repository is configured
if ! git config remote.origin.url > /dev/null; then
    echo "❌ No remote repository configured."
    echo "Please create a new repository on GitHub (https://github.com/new) and run:"
    echo ""
    echo "  git remote add origin <YOUR_REPO_URL>"
    echo ""
    exit 1
fi

echo "🚀 Deploying to GitHub Pages..."

# Push the current branch to gh-pages branch on remote
# We force push to ensure the pages branch matches this build exactly
git push origin HEAD:gh-pages --force

echo "✅ Deployed! Your game should be live at: https://<USERNAME>.github.io/<REPO_NAME>/"
echo "   (Allow a few minutes for changes to propagate)"
