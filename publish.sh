#!/usr/bin/env bash
# Render the site and publish it to GitHub Pages (branch gh-pages). Run from Git Bash: ./publish.sh
set -euo pipefail
cd "$(dirname "$0")"
rm -rf _site
quarto render
touch _site/.nojekyll
[ -f CNAME ] && cp CNAME _site/CNAME
url=$(git remote get-url origin)
src=$(git rev-parse --short HEAD)
cd _site
rm -rf .git
git init -q -b gh-pages
git add -A
git -c user.name="$(git -C .. config user.name)" -c user.email="$(git -C .. config user.email)" commit -q -m "Publish site from $src"
git push -q --force "$url" gh-pages
rm -rf .git
echo "published from commit $src"
