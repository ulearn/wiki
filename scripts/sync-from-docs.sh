#!/bin/bash
# Sync Google Sites markdown to Next.js app structure

SOURCE_DIR="/home/hub/public_html/wiki/Docs/GoogleSite"
TARGET_DIR="/home/hub/public_html/wiki/app/pages"

echo "🔄 Syncing Google Sites content to Next.js app..."

# Find all index.md files and copy them
find "$SOURCE_DIR" -name "index.md" | while read -r file; do
  rel_path="${file#$SOURCE_DIR/}"
  dir_path=$(dirname "$rel_path")
  
  # Convert to lowercase with hyphens
  target_path=$(echo "$dir_path" | tr '[:upper:]' '[:lower:]' | tr '_' '-' | tr ' ' '-')
  
  mkdir -p "$TARGET_DIR/$target_path"
  cp "$file" "$TARGET_DIR/$target_path/index.mdx"
  
  echo "✓ $target_path/index.mdx"
done

echo "✅ Sync complete! Run ./build-and-deploy.sh to build."
