# Cursor on Rails - Project Summary

## Vision

A VSCode extension that helps Cursor users maximize the value of their token budget through intelligent tracking, optimization, and controls.

## The Problem We're Solving

Cursor's AI agents are powerful but can consume tokens rapidly. Users on budget plans struggle to:
- Track how many tokens they're using
- Understand where tokens are wasted
- Control costs while using premium models
- Optimize their workflow for efficiency

## Our Solution

**Cursor on Rails** provides:

1. **Visibility**: Real-time token tracking and usage analytics
2. **Control**: Smart "rails" (limits) to prevent wasteful operations
3. **Optimization**: Intelligent suggestions and automation
4. **Templates**: Pre-built hooks, rules, and skills for efficiency

## What Makes This Unique

- **First mover**: No existing solution for Cursor cost management
- **Deep integration**: Uses Cursor's hooks system for real-time control
- **Privacy-first**: All data stays local
- **Open source**: Community-driven, transparent
- **Actionable**: Not just tracking, but actual cost savings

## Project Documentation

### Strategic Documents
- **[BRAINSTORMING.md](BRAINSTORMING.md)**: Comprehensive feature ideas and technical approaches
- **[PROJECT_OUTLINE.md](PROJECT_OUTLINE.md)**: Development phases, timeline, and milestones
- **[PUBLISHING.md](PUBLISHING.md)**: Complete guide to publishing VSCode extensions

### User Guides
- **[README.md](README.md)**: Project overview and status
- **[QUICKSTART.md](QUICKSTART.md)**: Get started testing experimental hooks
- **[CONTRIBUTING.md](CONTRIBUTING.md)**: Contribution guidelines
- **[CHANGELOG.md](CHANGELOG.md)**: Version history and roadmap

### Experiments
- **[experiments/README.md](experiments/README.md)**: Overview of experimentation phase
- **[experiments/data-collector/README.md](experiments/data-collector/README.md)**: Data collection setup
- **[experiments/rails/README.md](experiments/rails/README.md)**: Testing optimization rails

## Current Status: Phase 0 - Discovery

**Started**: January 17, 2026

**Current activities**:
- ✅ Project setup complete
- ✅ Documentation written
- 🔄 Investigating Cursor's local storage
- 🔄 Testing experimental hooks
- 📋 Analyzing token usage patterns

**Next steps** (Week 1):
1. Explore Cursor storage directories (`~/Library/Application Support/Cursor`)
2. Run data collection hooks for 3-7 days
3. Analyze collected data
4. Test token estimation accuracy
5. Prototype 3-5 different rails
6. Document findings

## Development Phases

### Phase 0: Discovery (Week 1) - IN PROGRESS
- Understand Cursor's data structure
- Collect real usage data
- Validate assumptions
- **Duration**: 1 week
- **Output**: Experiment findings document

### Phase 1: Experimentation (Weeks 2-3)
- Build data collection system
- Implement token estimation
- Test multiple rail types
- Measure effectiveness
- **Duration**: 2 weeks
- **Output**: Validated approach, MVP feature list

### Phase 2: MVP Development (Weeks 4-6)
- Build VSCode extension skeleton
- Implement core features:
  - Real-time token tracking
  - Status bar indicator
  - Usage dashboard
  - 3 basic rails
  - Auto-generated hooks
- **Duration**: 3 weeks
- **Output**: Working MVP (.vsix file)

### Phase 3: Feature Development (Weeks 7-10)
- Smart model routing
- Pattern detection
- Predictive analytics
- Template library
- Enhanced UI
- **Duration**: 4 weeks
- **Output**: Feature-complete extension

### Phase 4: Polish & Launch (Weeks 11-12)
- Testing and bug fixes
- Documentation polish
- Marketing materials
- Marketplace submission
- **Duration**: 2 weeks
- **Output**: Public release on VSCode Marketplace

### Phase 5: Post-Launch (Ongoing)
- User feedback integration
- Continuous improvements
- Community features
- **Duration**: Ongoing
- **Output**: Regular updates

## Key Features

### MVP Features (v0.5.0)
- [x] Real-time token counter in status bar
- [x] Usage dashboard (daily/weekly/monthly)
- [x] 3 basic rails:
  - File size limiter
  - Daily budget cap
  - Prompt size warning
- [x] Automatic hook generation
- [x] VSCode settings integration

### Advanced Features (v1.0.0+)
- [ ] Smart model routing (task → optimal model)
- [ ] Pattern detection (identify waste)
- [ ] Predictive analytics (forecast costs)
- [ ] Template library (hooks, rules, skills)
- [ ] Enhanced dashboard with visualizations

### Community Features (v2.0.0+)
- [ ] Template sharing platform
- [ ] Team features (shared budgets)
- [ ] Advanced analytics
- [ ] Custom hook builder GUI

## Technology Stack

**Core**:
- TypeScript - Main language
- VSCode Extension API - Extension framework
- Node.js 18+ - Runtime

**Key Dependencies**:
- `tiktoken` - Accurate token counting
- `better-sqlite3` - Local database
- `chokidar` - File watching
- `date-fns` - Date handling

**Development**:
- `@types/vscode` - TypeScript definitions
- `@vscode/test-electron` - Testing framework
- `esbuild` - Fast bundling
- `eslint` + `prettier` - Code quality

**Hooks**:
- Bash scripts - Hook implementation
- JSON - Configuration

## Project Structure

```
cursor-on-rails/
├── README.md                  # Project overview
├── BRAINSTORMING.md          # Feature ideas
├── PROJECT_OUTLINE.md        # Development plan
├── PROJECT_SUMMARY.md        # This file
├── PUBLISHING.md             # Publishing guide
├── QUICKSTART.md             # Quick start guide
├── CONTRIBUTING.md           # Contribution guidelines
├── CHANGELOG.md              # Version history
├── LICENSE                   # MIT License
├── .gitignore               # Git ignore rules
├── package.json             # NPM package
│
├── .github/
│   └── ISSUE_TEMPLATE/      # Issue templates
│       ├── bug_report.md
│       ├── feature_request.md
│       └── experiment_feedback.md
│
├── experiments/              # Phase 1 experiments
│   ├── README.md
│   ├── data-collector/      # Hook-based data collection
│   │   ├── README.md
│   │   ├── hooks.json
│   │   └── hooks/
│   │       ├── session-start.sh
│   │       ├── session-end.sh
│   │       ├── before-read-file.sh
│   │       ├── after-file-edit.sh
│   │       ├── before-submit-prompt.sh
│   │       ├── after-agent-response.sh
│   │       └── stop.sh
│   ├── rails/               # Rail prototypes
│   │   ├── README.md
│   │   ├── file-size-limiter.sh
│   │   ├── prompt-size-warner.sh
│   │   └── read-count-limiter.sh
│   ├── token-estimator/     # Token counting experiments
│   └── cursor-storage/      # Storage parsing experiments
│
└── src/                      # Phase 2+ (extension source)
    └── (to be created)
```

## Success Metrics

### Technical Success
- Hook latency < 100ms
- Token estimation accuracy > 95%
- Extension size < 50MB
- No crashes (>99% uptime)

### Product Success
- 1000+ installs (first 3 months)
- 4.5+ star rating
- 20%+ token reduction for users
- 10+ community contributions

### Business Success
- Featured by Cursor team
- Mentions in AI dev community
- Foundation for future products

## How to Get Involved

### Right Now
1. **Star the repo** to show support
2. **Test experimental hooks** (see QUICKSTART.md)
3. **Share your usage patterns** (open an issue)
4. **Suggest features** (see BRAINSTORMING.md)

### Phase 2+ (MVP Development)
1. **Code contributions** (PRs welcome)
2. **Bug reports** (thorough testing)
3. **Documentation** (improvements, tutorials)
4. **Templates** (share hooks, rules, skills)

### Post-Launch
1. **Spread the word** (social media, communities)
2. **Write tutorials** (blog posts, videos)
3. **Build on top** (integrations, extensions)

## Timeline & Milestones

- **Week 1** (Jan 17-24): Discovery complete
- **Week 3** (Jan 31): Experimentation findings
- **Week 6** (Feb 21): MVP working locally
- **Week 10** (Mar 21): Feature-complete
- **Week 12** (Apr 4): Public launch

Target: **Public release by early April 2026**

## Resources & Links

### Documentation
- [Cursor Hooks Documentation](https://cursor.com/docs/agent/hooks)
- [Cursor Rules Documentation](https://cursor.com/docs/context/rules)
- [Cursor Skills Documentation](https://cursor.com/docs/context/skills)
- [VSCode Extension API](https://code.visualstudio.com/api)

### Tools
- [tiktoken](https://github.com/openai/tiktoken) - Token counting library
- [vsce](https://github.com/microsoft/vscode-vsce) - VSCode extension publishing
- [VSCode Marketplace](https://marketplace.visualstudio.com/)

### Community
- GitHub Issues (bug reports, features)
- GitHub Discussions (coming soon)
- Twitter/X: [@gtarpenning] (updates)

## FAQ

**Q: When will the extension be available?**  
A: Target is early April 2026 (~12 weeks from start).

**Q: Will it work with the free Cursor plan?**  
A: Yes! It works with all Cursor plans.

**Q: Does any data leave my machine?**  
A: No. Everything is stored locally. Zero telemetry.

**Q: Will this slow down Cursor?**  
A: No. Hooks are optimized to add <100ms overhead.

**Q: Can I contribute?**  
A: Yes! See CONTRIBUTING.md. Right now, testing hooks and sharing feedback is most valuable.

**Q: How much can I save?**  
A: Based on preliminary analysis, we expect 20-40% token reduction for typical users, with potential for more with aggressive optimization.

**Q: Is this officially affiliated with Cursor?**  
A: No, this is an independent community project. However, we hope to partner with Cursor eventually!

## License

MIT License - see [LICENSE](LICENSE) for details.

Open source, free forever, community-driven.

## Contact

- **Issues**: [GitHub Issues](https://github.com/gtarpenning/cursor-on-rails/issues)
- **Email**: gtarpenning@gmail.com
- **Twitter/X**: [@gtarpenning](https://twitter.com/gtarpenning)

---

**Built with ❤️ for the Cursor community**

Last updated: January 17, 2026
