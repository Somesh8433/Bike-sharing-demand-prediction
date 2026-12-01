#!/usr/bin/env bash
# Usage: ./push_to_github.sh YOUR_USERNAME
set -e
USER="${1:?Pass your GitHub username}"
REPO="bike-sharing-demand-prediction"
sed -i.bak "s/YOUR_USERNAME/$USER/g" README.md && rm -f README.md.bak
git init -b main
git add .
git commit -m "Initial commit: bike sharing demand prediction"
git remote add origin "https://github.com/$USER/$REPO.git"
git push -u origin main
