# Publishing a VSCode Extension

This guide covers the complete process of publishing your extension to the Visual Studio Code Marketplace.

## Prerequisites

Before you can publish, you need:

1. **A Microsoft/Azure Account**
   - Can be personal Microsoft account or Azure AD account
   - Free to create

2. **An Azure DevOps Organization**
   - Required for managing publishers
   - Free tier available

3. **A Personal Access Token (PAT)**
   - Used to authenticate with the marketplace

4. **Your Extension Ready**
   - Tested and working
   - Documentation complete
   - package.json properly configured

---

## Step 1: Prepare Your Extension

### 1.1 Configure package.json

Ensure your `package.json` has all required fields:

```json
{
  "name": "cursor-on-rails",
  "displayName": "Cursor on Rails",
  "description": "Intelligent token usage tracking and cost optimization for Cursor AI agents",
  "version": "1.0.0",
  "publisher": "your-publisher-name",
  "engines": {
    "vscode": "^1.85.0"
  },
  "categories": [
    "Other",
    "Machine Learning"
  ],
  "keywords": [
    "cursor",
    "ai",
    "tokens",
    "cost",
    "optimization",
    "budget"
  ],
  "icon": "icon.png",
  "repository": {
    "type": "git",
    "url": "https://github.com/gtarpenning/cursor-on-rails"
  },
  "bugs": {
    "url": "https://github.com/gtarpenning/cursor-on-rails/issues"
  },
  "homepage": "https://github.com/gtarpenning/cursor-on-rails#readme",
  "license": "MIT"
}
```

**Important fields**:
- `name`: Lowercase, no spaces (used in URLs)
- `displayName`: Human-readable name
- `publisher`: Your publisher ID (created in step 2)
- `icon`: 128x128 PNG recommended
- `repository`: Link to GitHub
- `categories`: Help users find your extension

### 1.2 Create Essential Files

**README.md**: Marketplace uses this as the main page
```markdown
# Cursor on Rails

Intelligent token usage tracking and cost optimization for Cursor AI agents.

## Features
- Real-time token tracking
- Smart budget controls
- File access optimization
- Cost analytics

## Quick Start
1. Install extension
2. Extension activates automatically
3. Check status bar for token count

## Configuration
...
```

**CHANGELOG.md**: Document all changes
```markdown
# Changelog

## [1.0.0] - 2026-01-XX
### Added
- Initial release
- Real-time token tracking
- Basic rails (file size, budget, prompt size)
- Dashboard with usage analytics
```

**LICENSE**: Include full license text
```
MIT License

Copyright (c) 2026 Griffin Tarpenning

Permission is hereby granted...
```

### 1.3 Add Icon and Banner

**Icon** (`icon.png`):
- 128x128 pixels
- PNG format
- Clear, simple design
- Looks good on light and dark backgrounds

**Banner** (optional, in package.json):
```json
{
  "galleryBanner": {
    "color": "#1e1e1e",
    "theme": "dark"
  }
}
```

### 1.4 Create .vscodeignore

Exclude files you don't want in the published package:

```
.vscode/**
.vscode-test/**
src/**
.gitignore
.yarnrc
vsc-extension-quickstart.md
**/tsconfig.json
**/.eslintrc.json
**/*.map
**/*.ts
!dist/**
node_modules/**
experiments/**
.cursor/**
*.log
```

This keeps your extension small and fast to download.

---

## Step 2: Create Publisher Account

### 2.1 Create Azure DevOps Organization

1. Go to https://dev.azure.com
2. Sign in with Microsoft account
3. Click "Create new organization"
4. Choose a name (e.g., "my-vscode-extensions")
5. Complete setup

### 2.2 Create Personal Access Token (PAT)

1. In Azure DevOps, click user icon (top right)
2. Select "Personal access tokens"
3. Click "+ New Token"
4. Configure:
   - **Name**: "VSCode Marketplace"
   - **Organization**: Select your organization
   - **Expiration**: Set to 90 days (or custom)
   - **Scopes**: Select "Custom defined"
   - Check **"Marketplace"** → **"Manage"**
5. Click "Create"
6. **IMPORTANT**: Copy the token immediately (you can't see it again)
7. Save it securely (password manager)

### 2.3 Create Publisher

1. Go to https://marketplace.visualstudio.com/manage
2. Sign in (same Microsoft account)
3. Click "Create publisher"
4. Fill in:
   - **ID**: Unique identifier (e.g., "johndoe" or "acme-corp")
   - **Name**: Display name
   - **Email**: Contact email
5. Click "Create"

**Note**: Publisher ID must be unique across all of VS Code Marketplace. It becomes part of your extension ID: `publisher.extension-name`

---

## Step 3: Install Publishing Tools

### 3.1 Install vsce (VSCode Extensions tool)

```bash
npm install -g @vscode/vsce
```

or use it directly:

```bash
npx @vscode/vsce
```

### 3.2 Authenticate vsce

```bash
vsce login your-publisher-name
```

When prompted, paste your Personal Access Token.

---

## Step 4: Package Your Extension

### 4.1 Build Your Extension

```bash
npm run compile
# or
npm run build
```

Make sure there are no errors.

### 4.2 Create VSIX Package

```bash
vsce package
```

This creates a `.vsix` file (e.g., `cursor-on-rails-1.0.0.vsix`).

**What vsce does**:
- Validates package.json
- Checks for required files
- Bundles everything
- Creates installable package

### 4.3 Test the Package Locally

Before publishing, test the .vsix file:

```bash
code --install-extension cursor-on-rails-1.0.0.vsix
```

or in VSCode:
1. Open Extensions view (Cmd+Shift+X)
2. Click "..." menu (top right)
3. Select "Install from VSIX..."
4. Choose your .vsix file

**Test thoroughly**:
- All features work
- No errors in console
- Settings load correctly
- Documentation is clear

---

## Step 5: Publish to Marketplace

### 5.1 Publish

```bash
vsce publish
```

This will:
1. Package your extension
2. Upload to marketplace
3. Make it publicly available

**First publish takes ~5-10 minutes** for the extension to appear in marketplace.

### 5.2 Publish Specific Version

```bash
vsce publish patch  # 1.0.0 → 1.0.1
vsce publish minor  # 1.0.0 → 1.1.0
vsce publish major  # 1.0.0 → 2.0.0
```

Or specify exact version:

```bash
vsce publish 1.0.1
```

### 5.3 Verify Publication

1. Go to https://marketplace.visualstudio.com/
2. Search for your extension
3. Check all details are correct
4. Test installation from marketplace

---

## Step 6: Manage Your Extension

### 6.1 Update Extension

When you have changes:

1. Update version in package.json
2. Add entry to CHANGELOG.md
3. Build and test
4. Run `vsce publish`

### 6.2 Unpublish (If Needed)

**Unpublish specific version**:
```bash
vsce unpublish your-publisher.cursor-on-rails@1.0.0
```

**Unpublish completely**:
```bash
vsce unpublish your-publisher.cursor-on-rails
```

⚠️ **Warning**: Unpublishing affects all users who have it installed.

### 6.3 Marketplace Management Portal

Visit https://marketplace.visualstudio.com/manage

Here you can:
- View install statistics
- Read reviews
- Update description
- Manage Q&A
- View acquisition trends

---

## Alternative: GitHub Releases

You can also distribute .vsix files via GitHub Releases:

### Steps:
1. Create release on GitHub
2. Upload .vsix as release asset
3. Users can download and install manually

**Pros**:
- No publisher account needed
- Full control
- Private/beta releases

**Cons**:
- Not in marketplace
- No auto-updates
- Manual installation

---

## Continuous Deployment (Advanced)

### GitHub Actions for Auto-Publishing

Create `.github/workflows/publish.yml`:

```yaml
name: Publish Extension

on:
  push:
    tags:
      - 'v*'

jobs:
  publish:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
      
      - name: Install dependencies
        run: npm ci
      
      - name: Build
        run: npm run compile
      
      - name: Publish
        run: npx @vscode/vsce publish -p ${{ secrets.VSCE_TOKEN }}
        env:
          VSCE_TOKEN: ${{ secrets.VSCE_TOKEN }}
```

**Setup**:
1. Add your PAT as GitHub secret: `VSCE_TOKEN`
2. Push a tag: `git tag v1.0.0 && git push --tags`
3. GitHub Actions automatically publishes

---

## Best Practices

### 1. Semantic Versioning
- **MAJOR** (1.0.0 → 2.0.0): Breaking changes
- **MINOR** (1.0.0 → 1.1.0): New features
- **PATCH** (1.0.0 → 1.0.1): Bug fixes

### 2. Quality Checklist
- [ ] All features tested
- [ ] Documentation complete
- [ ] No console errors
- [ ] README has screenshots
- [ ] CHANGELOG updated
- [ ] Version bumped
- [ ] License included
- [ ] Icon looks good

### 3. Marketing
- **Good README**: Clear features, screenshots, GIFs
- **Keywords**: Help discoverability
- **Categories**: Choose relevant ones
- **Engage**: Respond to reviews and Q&A

### 4. Monitoring
- Check install stats weekly
- Read reviews (respond to negative ones)
- Monitor GitHub issues
- Track error reports

### 5. Security
- Never commit PAT to git
- Use secrets in CI/CD
- Regenerate PAT periodically
- Review dependencies for vulnerabilities

---

## Troubleshooting

### "Publisher not found"
- Verify publisher ID in package.json matches your publisher
- Ensure you're logged in: `vsce login your-publisher`

### "Make sure to edit the README.md file"
- vsce checks for placeholder content
- Replace boilerplate with real content

### "Missing repository field"
- Add repository URL to package.json
- Must be public repository

### "Icon not found"
- Ensure icon.png exists
- Check path in package.json
- Use 128x128 PNG

### Extension not appearing in marketplace
- Wait 5-10 minutes after first publish
- Clear browser cache
- Check https://marketplace.visualstudio.com/manage for status

### Auto-update not working for users
- Marketplace handles updates automatically
- Users must have auto-update enabled in VSCode
- Major versions might require manual update

---

## Resources

- [VSCode Publishing Docs](https://code.visualstudio.com/api/working-with-extensions/publishing-extension)
- [Marketplace Publisher Portal](https://marketplace.visualstudio.com/manage)
- [vsce CLI Reference](https://github.com/microsoft/vscode-vsce)
- [Extension Guidelines](https://code.visualstudio.com/api/references/extension-guidelines)
- [Marketplace FAQs](https://code.visualstudio.com/api/working-with-extensions/publishing-extension#common-questions)

---

## Quick Reference

```bash
# Install vsce
npm install -g @vscode/vsce

# Login
vsce login your-publisher

# Package
vsce package

# Publish
vsce publish

# Update versions
vsce publish patch  # 1.0.0 → 1.0.1
vsce publish minor  # 1.0.0 → 1.1.0
vsce publish major  # 1.0.0 → 2.0.0

# Unpublish
vsce unpublish your-publisher.extension-name
```

---

## For Cursor on Rails

When you're ready to publish:

1. Complete MVP (Phase 2)
2. Test extensively (Phase 4)
3. Create publisher account
4. Configure package.json with publisher ID
5. Create icon and polish README
6. Run `vsce package` and test .vsix
7. Run `vsce publish`
8. Announce on socials!

Good luck! 🚀
