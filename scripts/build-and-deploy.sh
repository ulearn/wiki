#!/bin/bash
# Build Next.js from scripts/next/ and deploy to /home/hub/public_html/wiki/

SOURCE_DIR="/home/hub/public_html/wiki/scripts/nextra"
DEPLOY_DIR="/home/hub/public_html/wiki"

cd "$SOURCE_DIR"

echo "🔨 Building Next.js site from $SOURCE_DIR..."
npm run build

if [ $? -ne 0 ]; then
  echo "❌ Build failed!"
  exit 1
fi

echo "🧹 Cleaning old deployment in $DEPLOY_DIR..."
cd "$DEPLOY_DIR"
# Remove only deployed content, preserve .htaccess and source files
rm -rf 404 company-structure contacts finance home mission policy process z-archive _next _not-found 2>/dev/null
find . -maxdepth 1 -type f \( -name "*.html" -o -name "*.txt" -o -name "*.svg" \) -delete 2>/dev/null

echo "📦 Deploying new build from $SOURCE_DIR/out to $DEPLOY_DIR..."
cp -r "$SOURCE_DIR/out"/* "$DEPLOY_DIR/"
rm -rf "$SOURCE_DIR/out"

echo "✅ Deployment complete!"
echo "📍 Site available at: https://hub.ulearnschool.com/wiki/"
