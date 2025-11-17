#!/usr/bin/env node

/**
 * Convert GoogleSite export to Nextra MDX pages
 *
 * This script reads the GoogleSite markdown files from Docs/GoogleSite/
 * and converts them to Nextra-compatible MDX pages in app/
 */

const fs = require('fs');
const path = require('path');

const SOURCE_DIR = path.join(__dirname, '../Docs/GoogleSite');
const TARGET_DIR = path.join(__dirname, '../app');

// Directories to skip
const SKIP_DIRS = ['Z-Archive', '.git'];

// Function to convert folder name to URL-friendly slug
function toSlug(name) {
  return name
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '');
}

// Function to convert folder name to display title
function toTitle(name) {
  return name
    .replace(/-/g, ' ')
    .replace(/_/g, ' ')
    .replace(/\b\w/g, c => c.toUpperCase());
}

// Process markdown content to make it MDX compatible
function processMarkdown(content) {
  // Remove the Google Sites source line
  content = content.replace(/^> Source: https:\/\/sites\.google\.com.*$/m, '');

  // Fix image syntax - Nextra supports standard markdown images
  // Images are already in markdown format, so we're good

  // Clean up extra whitespace
  content = content.trim();

  return content;
}

// Recursively convert directory structure
function convertDirectory(sourceDir, targetDir, metaData = {}) {
  if (!fs.existsSync(sourceDir)) {
    console.log(`Source directory does not exist: ${sourceDir}`);
    return;
  }

  const entries = fs.readdirSync(sourceDir, { withFileTypes: true });

  for (const entry of entries) {
    const sourcePath = path.join(sourceDir, entry.name);

    // Skip certain directories
    if (entry.isDirectory() && SKIP_DIRS.includes(entry.name)) {
      console.log(`Skipping: ${entry.name}`);
      continue;
    }

    if (entry.isDirectory()) {
      const slug = toSlug(entry.name);
      const targetPath = path.join(targetDir, slug);

      // Create target directory
      if (!fs.existsSync(targetPath)) {
        fs.mkdirSync(targetPath, { recursive: true });
        console.log(`Created directory: ${targetPath}`);
      }

      // Check if this directory has an index.md file
      const indexPath = path.join(sourcePath, 'index.md');
      if (fs.existsSync(indexPath)) {
        // Read and process the markdown content
        let content = fs.readFileSync(indexPath, 'utf8');
        content = processMarkdown(content);

        // Write as page.mdx
        const targetFile = path.join(targetPath, 'page.mdx');
        fs.writeFileSync(targetFile, content);
        console.log(`Converted: ${indexPath} -> ${targetFile}`);

        // Add to meta data
        metaData[slug] = toTitle(entry.name);
      }

      // Recursively process subdirectories
      const subMetaData = {};
      convertDirectory(sourcePath, targetPath, subMetaData);

      // Write _meta.js for this directory if it has children
      if (Object.keys(subMetaData).length > 0) {
        const metaPath = path.join(targetPath, '_meta.js');
        const metaContent = `export default ${JSON.stringify(subMetaData, null, 2)}\n`;
        fs.writeFileSync(metaPath, metaContent);
        console.log(`Created _meta.js: ${metaPath}`);
      }
    }
    else if (entry.name === 'index.md' && sourceDir === SOURCE_DIR) {
      // Handle root-level index.md files separately
      // These might be special cases
      console.log(`Skipping root index.md: ${sourcePath}`);
    }
  }

  return metaData;
}

// Main execution
console.log('Starting GoogleSite to Nextra conversion...\n');
console.log(`Source: ${SOURCE_DIR}`);
console.log(`Target: ${TARGET_DIR}\n`);

// Create main app directory if it doesn't exist
if (!fs.existsSync(TARGET_DIR)) {
  fs.mkdirSync(TARGET_DIR, { recursive: true });
}

// Convert the directory structure
const rootMeta = {};
convertDirectory(SOURCE_DIR, TARGET_DIR, rootMeta);

// Write root _meta.js
if (Object.keys(rootMeta).length > 0) {
  const metaPath = path.join(TARGET_DIR, '_meta.js');
  const metaContent = `export default ${JSON.stringify(rootMeta, null, 2)}\n`;
  fs.writeFileSync(metaPath, metaContent);
  console.log(`\nCreated root _meta.js: ${metaPath}`);
}

console.log('\nConversion complete!');
