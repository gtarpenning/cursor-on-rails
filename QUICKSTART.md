# Quick Start Guide

## Current Status: Phase 0 - Discovery

The project is in early experimentation. You can help by testing the experimental hooks!

## For Users (Coming Soon)

The VSCode extension is not yet available. Check back in ~6-8 weeks for the MVP release.

**Want to be notified?** Star the repo or follow on Twitter: [@gtarpenning]

## For Contributors & Testers

### Prerequisites

- Cursor IDE installed
- Terminal access (macOS/Linux)
- Basic shell scripting knowledge (optional)

### Test the Experimental Hooks

#### Step 1: Clone the Repository

```bash
git clone https://github.com/gtarpenning/cursor-on-rails.git
cd cursor-on-rails
```

#### Step 2: Install Data Collection Hooks

Choose your test project:

```bash
# Navigate to your test project
cd /path/to/your/test/project

# Create .cursor directory if it doesn't exist
mkdir -p .cursor

# Copy hooks configuration
cp /path/to/cursor-on-rails/experiments/data-collector/hooks.json .cursor/hooks.json

# Copy hook scripts
cp -r /path/to/cursor-on-rails/experiments/data-collector/hooks/ .cursor/

# Make hooks executable
chmod +x .cursor/hooks/*.sh
```

#### Step 3: Restart Cursor

Close and reopen Cursor for hooks to take effect.

#### Step 4: Use Cursor Normally

- Work on your project for 3-7 days
- Use Cursor Agent for various tasks
- Perform different types of operations (edits, debugging, refactoring)

#### Step 5: Check Collected Data

```bash
# View logs
ls -lh ~/.cursor-on-rails/experiments/logs/

# Check session data
cat ~/.cursor-on-rails/experiments/logs/sessions.log

# Check file access patterns
cat ~/.cursor-on-rails/experiments/logs/file-access.log
```

#### Step 6: Share Your Findings

Open an issue on GitHub with:
- Summary of your usage
- Interesting patterns you noticed
- Suggestions for features
- Any issues encountered

### Test Experimental Rails (Optional)

Want to try token-saving rails?

#### Option 1: File Size Limiter

```bash
# Update your project's hooks.json
cat > .cursor/hooks.json << 'EOF'
{
  "version": 1,
  "hooks": {
    "beforeReadFile": [
      {
        "command": "./hooks/file-size-limiter.sh"
      }
    ]
  }
}
EOF

# Copy the rail script
cp /path/to/cursor-on-rails/experiments/rails/file-size-limiter.sh .cursor/hooks/
chmod +x .cursor/hooks/file-size-limiter.sh

# Restart Cursor
```

#### Option 2: Prompt Size Warner

```bash
cat > .cursor/hooks.json << 'EOF'
{
  "version": 1,
  "hooks": {
    "beforeSubmitPrompt": [
      {
        "command": "./hooks/prompt-size-warner.sh"
      }
    ]
  }
}
EOF

cp /path/to/cursor-on-rails/experiments/rails/prompt-size-warner.sh .cursor/hooks/
chmod +x .cursor/hooks/prompt-size-warner.sh

# Restart Cursor
```

### Cleanup

When you're done testing:

```bash
# Remove hooks from your project
rm .cursor/hooks.json
rm -rf .cursor/hooks/

# Optionally delete logs
rm -rf ~/.cursor-on-rails/experiments/logs/
```

## Development Setup (For Code Contributors)

Coming in Phase 2 (MVP Development).

For now, focus on:
- Testing hooks
- Sharing findings
- Suggesting features
- Reviewing documentation

## Need Help?

- **Issues**: Open a GitHub issue
- **Questions**: Check [BRAINSTORMING.md](BRAINSTORMING.md) and [PROJECT_OUTLINE.md](PROJECT_OUTLINE.md)
- **Ideas**: Add to GitHub Discussions (coming soon)

## What's Next?

Follow the project progress:

- **Phase 0** (Now): Discovery & experimentation
- **Phase 1** (Weeks 2-3): More experiments, findings documentation
- **Phase 2** (Weeks 4-6): MVP development
- **Phase 3** (Weeks 7-10): Advanced features
- **Phase 4** (Weeks 11-12): Public launch

Star ⭐ the repo to follow along!

## Timeline

- **Today**: Project setup complete
- **Next week**: Cursor storage exploration, more hook experiments
- **2-3 weeks**: Token estimation, pattern analysis
- **4-6 weeks**: Working MVP
- **8-10 weeks**: Feature-complete extension
- **12 weeks**: Public release on VSCode Marketplace

Thank you for being an early tester! 🚀
