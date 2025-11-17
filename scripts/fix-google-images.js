#!/usr/bin/env node

/**
 * Fix broken Google Sites images
 * - Convert clickable image links to icon + text links with Lucide icons
 * - Remove standalone decorative images
 * - Add icon imports to pages that need them
 */

const fs = require('fs');
const path = require('path');

const APP_DIR = path.join(__dirname, '../app');

// Map section names to appropriate Lucide icons
const iconMap = {
  'mission': 'Target',
  'resources': 'BookOpen',
  'knowledge-bank': 'BookMarked',
  'policy': 'FileText',
  'process': 'Workflow',
  'contact': 'Phone',
  'directory': 'Users',
  'hr': 'UserCog',
  'financial': 'DollarSign',
  'default': 'ArrowRight'
};

function getIconForUrl(url) {
  const urlLower = url.toLowerCase();
  for (const [key, icon] of Object.entries(iconMap)) {
    if (urlLower.includes(key)) {
      return icon;
    }
  }
  return iconMap.default;
}

function processContent(content, filePath) {
  let modified = content;
  let changes = 0;
  const iconsNeeded = new Set();

  // Pattern 1: Clickable images [![Image X](url)](link) -> icon + text link
  const clickableImagePattern = /\[!\[Image \d+\]\(https:\/\/lh3\.googleusercontent\.com\/[^\)]+\)\]\((https:\/\/sites\.google\.com\/[^\)]+)\)/g;

  modified = modified.replace(clickableImagePattern, (match, linkUrl) => {
    changes++;
    const urlParts = linkUrl.split('/');
    const pageName = urlParts[urlParts.length - 1] || urlParts[urlParts.length - 2];
    const displayName = pageName
      .replace(/-/g, ' ')
      .split(' ')
      .map(word => word.charAt(0).toUpperCase() + word.slice(1))
      .join(' ');

    const icon = getIconForUrl(linkUrl);
    iconsNeeded.add(icon);

    return `<${icon} className="inline-block mr-2" size={20} /> **[${displayName}](${linkUrl})**`;
  });

  // Pattern 2: Standalone images ![Image X](url) -> Remove
  const standaloneImagePattern = /!\[Image \d+\]\(https:\/\/lh3\.googleusercontent\.com\/[^\)]+\)/g;

  modified = modified.replace(standaloneImagePattern, (match) => {
    changes++;
    return ''; // Remove standalone images
  });

  // Add icon imports at the top if we used any icons
  if (iconsNeeded.size > 0) {
    const iconImports = `import { ${Array.from(iconsNeeded).join(', ')} } from 'lucide-react'\n\n`;
    // Check if there's already an import statement
    if (!modified.includes('from \'lucide-react\'')) {
      modified = iconImports + modified;
    }
  }

  if (changes > 0) {
    console.log(`${filePath}: ${changes} images replaced with icons`);
  }

  return modified;
}

function processDirectory(dir) {
  const entries = fs.readdirSync(dir, { withFileTypes: true });

  for (const entry of entries) {
    const fullPath = path.join(dir, entry.name);

    if (entry.isDirectory()) {
      processDirectory(fullPath);
    } else if (entry.name === 'page.mdx') {
      let content = fs.readFileSync(fullPath, 'utf8');
      const newContent = processContent(content, fullPath);

      if (content !== newContent) {
        fs.writeFileSync(fullPath, newContent);
      }
    }
  }
}

console.log('Starting image cleanup with Lucide icons...\n');
processDirectory(APP_DIR);
console.log('\nImage cleanup complete!');
