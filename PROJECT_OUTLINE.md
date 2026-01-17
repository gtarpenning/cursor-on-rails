# Cursor on Rails - Project Outline

## Project Phases

### Phase 0: Discovery & Setup (Week 1)
**Goal**: Understand Cursor's data structure and establish development environment

#### Tasks
- [x] Initial project structure
- [ ] Investigate Cursor storage locations
- [ ] Map data structures
- [ ] Set up development environment
- [ ] Create proof-of-concept hook

#### Deliverables
- Documentation of Cursor's storage format
- Working development environment
- Sample hook that logs data
- Understanding of token tracking mechanisms

#### Success Criteria
- Can read and parse Cursor session data
- Can create and execute a basic hook
- Know where token usage is stored (or how to estimate it)

---

### Phase 1: Experimentation (Weeks 2-3)
**Goal**: Build prototypes to validate core assumptions and gather real usage data

#### 1.1 Data Collection Experiment

**Objective**: Capture comprehensive agent usage data

**Implementation**:
```
cursor-on-rails/
├── experiments/
│   ├── data-collector/
│   │   ├── hooks/
│   │   │   ├── track-session.sh
│   │   │   ├── track-file-read.sh
│   │   │   ├── track-prompt.sh
│   │   │   └── track-agent-response.sh
│   │   ├── hooks.json
│   │   └── parser.ts          # Parse collected data
│   └── cursor-storage/
│       └── explorer.ts          # Parse Cursor's storage
```

**Activities**:
- Create comprehensive hook suite
- Run hooks for 1 week on personal projects
- Parse and analyze collected data
- Document findings

**Questions to Answer**:
- What data is available from hooks?
- What's in Cursor's storage files?
- How accurate can we estimate tokens?
- What are common wasteful patterns?

#### 1.2 Token Estimation Experiment

**Objective**: Build accurate token counting

**Implementation**:
```typescript
// experiments/token-estimator/
import { encoding_for_model } from 'tiktoken';

class TokenEstimator {
  estimatePrompt(text: string, attachments: File[]): number
  estimateResponse(text: string): number
  calculateCost(tokens: number, model: string): number
}
```

**Activities**:
- Implement estimator using tiktoken
- Compare estimates vs actual usage (if available)
- Test with various prompt types
- Calibrate accuracy

**Success Criteria**:
- Estimates within 5% of actual usage
- Handles all Cursor models (GPT-4, Claude, etc.)

#### 1.3 Rail Prototype Experiment

**Objective**: Test effectiveness of different rails

**Implementation**:
```
experiments/rails/
├── file-size-limiter.sh       # Block large files
├── read-count-limiter.sh      # Limit re-reads
├── prompt-size-warner.sh      # Warn on large prompts
└── session-budget.sh          # Track session costs
```

**Activities**:
- Implement 4-5 different rail types
- Use them for 1 week
- Measure token savings
- Gather UX feedback (on yourself)

**Metrics**:
- Tokens saved per rail type
- False positive rate (blocked when shouldn't)
- Annoyance factor (UX impact)

#### 1.4 Findings Documentation

**Deliverable**: `EXPERIMENT_FINDINGS.md`

Document:
- What works well
- What doesn't work
- Surprising insights
- Recommended MVP features
- Technical challenges encountered

---

### Phase 2: MVP Development (Weeks 4-6)
**Goal**: Build minimum viable extension with core features

#### 2.1 Core Architecture

```
cursor-on-rails/
├── src/
│   ├── extension.ts           # Extension entry point
│   ├── data/
│   │   ├── collector.ts       # Collect from hooks & storage
│   │   ├── storage.ts         # SQLite database
│   │   └── models.ts          # Data models
│   ├── analysis/
│   │   ├── tokenEstimator.ts
│   │   ├── costCalculator.ts
│   │   └── patternDetector.ts
│   ├── rails/
│   │   ├── railEngine.ts      # Execute rails
│   │   ├── budgetRail.ts
│   │   ├── fileSizeRail.ts
│   │   └── promptSizeRail.ts
│   ├── hooks/
│   │   ├── generator.ts       # Generate hook scripts
│   │   └── templates/         # Hook templates
│   │       ├── session.sh
│   │       ├── file-read.sh
│   │       └── prompt.sh
│   └── ui/
│       ├── statusBar.ts       # Bottom bar indicator
│       ├── dashboard/         # Webview panel
│       │   ├── index.html
│       │   ├── app.ts
│       │   └── styles.css
│       └── notifications.ts
├── package.json
├── tsconfig.json
└── .vscodeignore
```

#### 2.2 MVP Features

**Feature 1: Real-time Token Tracking**
- Status bar showing today's token usage
- Color-coded (green → yellow → red)
- Click to open dashboard

**Feature 2: Dashboard**
- Today/week/month usage
- Cost breakdown by model
- File access list (most read files)
- Session history

**Feature 3: Basic Rails (3 types)**
- File size limiter (configurable max size)
- Daily token budget (hard stop)
- Prompt size warning (alert only)

**Feature 4: Configuration**
- VSCode settings integration
- Enable/disable rails
- Set budget limits
- Configure file blocklist

**Feature 5: Hook Management**
- Auto-generate hooks on activation
- Update hooks when settings change
- Validate hook execution

#### 2.3 Technology Stack

**Core**:
- TypeScript
- VSCode Extension API
- Node.js

**Dependencies**:
- `tiktoken` - Token counting
- `better-sqlite3` - Local database
- `chokidar` - File watching (for Cursor storage)
- `date-fns` - Date handling

**Development**:
- `@types/vscode` - VSCode types
- `@vscode/test-electron` - Testing
- `esbuild` - Bundling
- `eslint` + `prettier` - Code quality

#### 2.4 Development Workflow

**Week 4: Foundation**
- Set up extension boilerplate
- Implement data collection
- Build token estimator
- Create database schema

**Week 5: Core Features**
- Build status bar indicator
- Create dashboard UI
- Implement 3 basic rails
- Hook generation system

**Week 6: Polish & Test**
- Settings integration
- Error handling
- User documentation
- Self-dogfooding

#### 2.5 MVP Success Criteria

- [ ] Extension installs and activates without errors
- [ ] Accurately tracks token usage (within 10%)
- [ ] Status bar updates in real-time
- [ ] Dashboard displays all metrics
- [ ] 3 rails working and configurable
- [ ] Hooks auto-generate and execute
- [ ] Can be packaged as .vsix
- [ ] Documentation complete

---

### Phase 3: Feature Development (Weeks 7-10)
**Goal**: Add advanced features based on MVP feedback

#### 3.1 Advanced Rails

**Smart Model Routing**:
- Analyze prompt complexity
- Suggest cheaper model for simple tasks
- Auto-route based on rules

**Context Management**:
- Detect context bloat
- Suggest files to remove
- Trigger early compaction

**Session Budgeting**:
- Allocate tokens per task
- Warn when budget exceeded
- Suggest task splitting

#### 3.2 Intelligent Analysis

**Pattern Detection**:
- Identify redundant file reads
- Detect inefficient workflows
- Find optimization opportunities

**Predictive Features**:
- Forecast monthly costs
- Anomaly detection
- Efficiency scoring

**Recommendations Engine**:
- Suggest better .cursorrules
- Recommend workflow changes
- Offer optimization tips

#### 3.3 Enhanced UI

**Dashboard Improvements**:
- Charts and graphs (usage over time)
- Detailed session breakdown
- File access heatmap
- Cost projections

**Notifications**:
- Smart alerts (not annoying)
- Actionable suggestions
- Achievement system (gamification?)

**Settings**:
- Visual rule builder
- Import/export configurations
- Preset templates

#### 3.4 Template Library

**Hook Templates**:
- Security scanning
- PII detection
- Cost optimization
- Audit logging

**Rule Templates**:
- Token minimalist
- Cost-conscious developer
- Security-focused
- Team collaboration

**Skill Templates**:
- Efficient debugging
- Smart refactoring
- Focused feature development

#### 3.5 Feature Priority

**Must Have**:
- Smart model routing
- Pattern detection
- Enhanced dashboard

**Should Have**:
- Predictive analytics
- Template library
- Better notifications

**Nice to Have**:
- Gamification
- Team features
- Community sharing

---

### Phase 4: Polish & Launch (Weeks 11-12)
**Goal**: Production-ready extension for public release

#### 4.1 Quality Assurance

**Testing**:
- Unit tests (core logic)
- Integration tests (VSCode APIs)
- End-to-end tests (user workflows)
- Performance testing (hook latency)

**Security**:
- Code review
- Dependency audit
- Privacy review (no data leaves machine)

**Compatibility**:
- Test on macOS, Windows, Linux
- Test with different Cursor versions
- Validate hook compatibility

#### 4.2 Documentation

**User Documentation**:
- README.md (clear, concise)
- QUICK_START.md (5-minute setup)
- CONFIGURATION.md (all settings)
- FAQ.md (common issues)

**Developer Documentation**:
- CONTRIBUTING.md
- ARCHITECTURE.md
- API.md (for extensibility)

**Marketing Materials**:
- Screenshots/GIFs
- Video demo (2 minutes)
- Blog post announcement

#### 4.3 Launch Preparation

**Pre-launch Checklist**:
- [ ] All tests passing
- [ ] Documentation complete
- [ ] Package size optimized
- [ ] No hardcoded paths/secrets
- [ ] License added
- [ ] Changelog created
- [ ] Version 1.0.0 tagged

**Publishing** (see PUBLISHING.md):
- [ ] Create publisher account
- [ ] Package extension
- [ ] Publish to marketplace
- [ ] Set up repository
- [ ] Push to GitHub

**Announcement**:
- [ ] Post on X/Twitter
- [ ] Share on Reddit (r/cursor)
- [ ] Post in Cursor Discord/Community
- [ ] Email Cursor team (potential partnership)

---

### Phase 5: Post-Launch (Ongoing)
**Goal**: Maintain, improve, and grow the extension

#### 5.1 User Feedback Loop

**Channels**:
- GitHub Issues
- Extension reviews
- Twitter/X mentions
- Direct feedback

**Metrics to Track**:
- Install count
- Active users
- Token savings (aggregate)
- User ratings
- Feature requests

#### 5.2 Iteration Cycle

**Weekly**:
- Monitor error logs
- Triage new issues
- Respond to user feedback

**Monthly**:
- Analyze usage patterns
- Prioritize feature requests
- Release updates

**Quarterly**:
- Major feature releases
- Architecture improvements
- Community engagement

#### 5.3 Future Enhancements

**Version 1.1**:
- Community template sharing
- Export/import configurations
- Better model cost tracking

**Version 1.2**:
- Team features (shared budgets)
- Advanced analytics
- Custom hook builder (GUI)

**Version 2.0**:
- AI-powered optimization
- Automatic rule generation
- Multi-project management

---

## Development Principles

### 1. Privacy First
- All data stored locally
- No telemetry without consent
- Transparent data handling

### 2. Performance Conscious
- Hooks execute in <100ms
- Async operations where possible
- Efficient data storage

### 3. User Experience
- Non-intrusive notifications
- Clear, actionable insights
- Sensible defaults

### 4. Open Source Spirit
- MIT licensed
- Well documented
- Community contributions welcome

### 5. Sustainable Development
- Clean architecture
- Good test coverage
- Maintainable codebase

---

## Resource Requirements

### Time Commitment
- **Phase 0**: 5-10 hours
- **Phase 1**: 20-30 hours
- **Phase 2**: 40-60 hours
- **Phase 3**: 40-60 hours
- **Phase 4**: 20-30 hours
- **Total**: ~125-190 hours (~3-5 months part-time)

### Skills Needed
- TypeScript/JavaScript
- VSCode Extension API
- Shell scripting (for hooks)
- UI development (HTML/CSS)
- Database basics (SQLite)

### Tools Required
- VSCode with Extension development setup
- Cursor IDE (for testing)
- Node.js 18+
- Git

---

## Risk Management

### Technical Risks

**Risk**: Cursor changes storage format
- *Mitigation*: Abstract data access layer, graceful degradation

**Risk**: Hooks add too much latency
- *Mitigation*: Benchmark early, optimize critical path

**Risk**: Token estimation inaccurate
- *Mitigation*: Use official tokenizers, calibrate with real data

### Product Risks

**Risk**: Users find rails annoying
- *Mitigation*: Make everything configurable, sensible defaults

**Risk**: Low adoption
- *Mitigation*: Clear value prop, easy setup, good docs

**Risk**: Competing extension appears
- *Mitigation*: First mover advantage, community focus, open source

### Operational Risks

**Risk**: Can't maintain long-term
- *Mitigation*: Good architecture, community contributions

**Risk**: Legal issues with Cursor
- *Mitigation*: Review ToS, reach out to team, stay above board

---

## Success Metrics

### Technical Success
- <100ms hook latency
- >95% uptime (no crashes)
- <50MB extension size
- >90% token estimation accuracy

### Product Success
- 1000+ installs (first 3 months)
- 4.5+ star rating
- 20%+ token reduction for users
- 10+ community contributions

### Business Success
- Featured by Cursor
- Mentioned in AI dev community
- Potential partnership opportunities
- Foundation for future products

---

## Next Steps (Week 1)

1. **Today**: Set up project structure ✓
2. **Day 2**: Explore Cursor storage directories
3. **Day 3**: Create first experimental hook
4. **Day 4**: Run hook for 24h, analyze data
5. **Day 5**: Implement token estimator
6. **Weekend**: Test different rail prototypes
7. **End of Week**: Document findings, plan MVP

Let's start with Phase 0 and see what we discover!
