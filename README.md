# Cursor on Rails

> Intelligent token usage tracking and cost optimization for Cursor AI agents

## The Problem

Cursor's powerful AI agents are amazing but can consume tokens rapidly. If you're on a budget plan and want to use premium models like Claude Sonnet 4.5, it's easy to blow through your monthly allocation. You need visibility into token usage and smart controls to maximize value per token.

## The Solution

Cursor on Rails is a VSCode extension that provides:

- **Real-time token tracking**: See exactly how many tokens you're using
- **Smart budget controls**: Set limits and get alerts before you overspend
- **Intelligent rails**: Prevent wasteful operations like reading huge files or redundant file access
- **Usage analytics**: Understand your patterns and optimize your workflow
- **Hook templates**: Pre-built Cursor hooks for common optimization scenarios

## Status

🚧 **In Development** - Currently in Phase 0 (Discovery & Experimentation)

This project is being built in the open. Follow along as we:
1. Discover how Cursor stores data locally
2. Experiment with hooks and token tracking
3. Build a working MVP
4. Launch to the marketplace

Star this repo to follow the journey!

## Project Documentation

- **[BRAINSTORMING.md](BRAINSTORMING.md)**: Ideas, features, and technical approaches
- **[PROJECT_OUTLINE.md](PROJECT_OUTLINE.md)**: Development phases and timeline
- **[PUBLISHING.md](PUBLISHING.md)**: How to publish a VSCode extension

## Planned Features

### Phase 1 (MVP)
- ✅ Real-time token counter in status bar
- ✅ Usage dashboard with daily/weekly/monthly stats
- ✅ Basic rails: file size limits, daily budget, prompt warnings
- ✅ Automatic hook generation
- ✅ Configuration via VSCode settings

### Phase 2 (Advanced)
- 🔄 Smart model routing (cheap models for simple tasks)
- 🔄 Pattern detection (identify wasteful behaviors)
- 🔄 Predictive analytics (forecast monthly costs)
- 🔄 Template library (hooks, rules, skills)
- 🔄 Enhanced dashboard with charts

### Phase 3 (Community)
- 📋 Template sharing
- 📋 Community-contributed hooks
- 📋 Team features
- 📋 Advanced analytics

## How It Works

Cursor on Rails uses three primary mechanisms:

1. **Hooks**: Intercepts agent operations using [Cursor's hooks system](https://cursor.com/docs/agent/hooks)
2. **Local Storage**: Parses Cursor's local data (likely in `~/Library/Application Support/Cursor/User/workspaceStorage`)
3. **Token Estimation**: Uses tiktoken to accurately estimate token usage

The extension runs entirely locally - no data leaves your machine.

## Tech Stack

- **TypeScript**: Core language
- **VSCode Extension API**: Extension framework
- **Cursor Hooks**: Agent interception
- **SQLite**: Local data storage
- **tiktoken**: Token counting
- **Shell Scripts**: Hook implementation

## Getting Started (For Contributors)

### Prerequisites
- Node.js 18+
- VSCode with extension development setup
- Cursor IDE (for testing)

### Setup

```bash
# Clone the repo
git clone https://github.com/gtarpenning/cursor-on-rails.git
cd cursor-on-rails

# Install dependencies
npm install

# Start development
npm run watch

# In VSCode, press F5 to launch Extension Development Host
```

### Project Structure

```
cursor-on-rails/
├── experiments/        # Prototypes and experiments (Phase 1)
├── src/               # Extension source code (Phase 2+)
├── hooks/             # Hook templates
├── docs/              # Documentation
├── BRAINSTORMING.md   # Feature ideas
├── PROJECT_OUTLINE.md # Development plan
└── PUBLISHING.md      # Publishing guide
```

## Contributing

This project is in early development. Contributions welcome once we've completed the experimentation phase!

### How You Can Help Now
1. **Star the repo** to show interest
2. **Share your Cursor usage patterns** (open an issue)
3. **Test experimental hooks** (when available)
4. **Suggest features** (see BRAINSTORMING.md)

### Future Contributions
- Code contributions
- Hook templates
- Documentation improvements
- Bug reports and testing

## Philosophy

1. **Privacy First**: All data stays local
2. **Performance Conscious**: Minimal overhead (<100ms)
3. **User Experience**: Non-intrusive, actionable insights
4. **Open Source**: Community-driven development

## Roadmap

- **Week 1-2**: Discovery (understand Cursor's data)
- **Week 3-4**: Experimentation (prototype hooks)
- **Week 5-8**: MVP Development
- **Week 9-10**: Polish & Launch
- **Ongoing**: Community features

## FAQ

### Does this work with Cursor's terms of service?
Yes. We only use public APIs (hooks) and read local data that Cursor creates on your machine.

### Will this slow down Cursor?
No. Hooks are designed to be fast (<100ms overhead) and run asynchronously when possible.

### How accurate is token tracking?
We use official tokenizers (tiktoken) and aim for >95% accuracy. We'll validate against actual usage during experimentation.

### Does any data leave my machine?
No. Everything is stored locally. No telemetry, no cloud sync.

### Can I use this with the free Cursor plan?
Yes! It works with all Cursor plans. It's especially useful if you're on the Pro plan and want to maximize your token allocation.

## License

MIT License - see [LICENSE](LICENSE) for details

## Author

Built by [@gtarpenning](https://github.com/gtarpenning)

Questions? Open an issue or reach out on X/Twitter: [@gtarpenning](https://twitter.com/gtarpenning)

---

**Note**: This is an independent project and is not officially affiliated with Cursor.

Star ⭐ this repo to follow development!
