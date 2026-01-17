# Cursor on Rails - Brainstorming & Ideas

## Core Problem
Cursor's powerful AI agents can consume tokens rapidly, making it difficult to stay within budget constraints while using premium models. Users need visibility, control, and intelligent optimization to maximize value per token.

## Data Sources

### 1. Cursor's Local Storage
- **Location**: `~/Library/Application Support/Cursor/User/workspaceStorage`
- **Potential data**: Session logs, command history, token usage, file access patterns
- **Other locations to investigate**:
  - `~/Library/Application Support/Cursor/logs`
  - `~/Library/Application Support/Cursor/User/globalStorage`
  - Workspace-specific `.cursor` directories

### 2. Hook Interception Points
From the Cursor Hooks documentation, we can intercept:
- `beforeReadFile` / `afterFileEdit` - Track file operations
- `beforeShellExecution` / `afterShellExecution` - Monitor commands
- `beforeSubmitPrompt` - Analyze prompt size before submission
- `afterAgentResponse` / `afterAgentThought` - Measure output tokens
- `sessionStart` / `sessionEnd` - Session metrics
- `preCompact` - Context window management
- `stop` - Track completion status

### 3. Real-time Metrics We Can Derive
- Tokens per request (prompt + completion)
- File read patterns (which files, how often, size)
- Context window utilization
- Failed vs successful requests
- Time per request
- Model usage distribution

## Actionable Rails & Features

### Tier 1: Visibility (Must Have)

#### Real-time Token Dashboard
- Current session usage
- Daily/weekly/monthly totals
- Cost breakdown by model
- Projected monthly spend
- Cost per task/conversation
- Visual alerts when approaching limits

#### File Access Analytics
- Most read files
- Redundant file reads (same file multiple times)
- Large files being read (potential optimization targets)
- File read patterns by agent mode (Agent vs Tab)

#### Prompt Analysis
- Average prompt size
- Attachment analysis (oversized files)
- Context bloat detection

### Tier 2: Preventive Controls (High Priority)

#### Budget Rails
- **Daily token cap**: Hard stop after X tokens
- **Per-request limits**: Block prompts over certain size
- **Session budgets**: Allocate tokens per task
- **Model routing**: Auto-downgrade to cheaper models for simple tasks

#### File Access Controls
- **Blocklist**: Prevent reading certain file types (logs, builds, etc.)
- **Size limits**: Block files over X KB from being read
- **Rate limiting**: Max N file reads per request
- **Smart caching**: Avoid re-reading unchanged files

#### Prompt Optimization
- **Attachment warnings**: Alert before submitting large files
- **Context pruning suggestions**: Recommend removing unnecessary context
- **Template validation**: Check prompts against best practices

### Tier 3: Intelligent Optimization (Advanced)

#### Smart Model Selection
- **Task classification**: Analyze prompt complexity
- **Auto-routing**: Simple edits → cheaper model, complex tasks → premium model
- **Cost-benefit analysis**: Estimate if premium model worth the cost

#### Context Management
- **Aggressive compaction triggers**: Force summarization earlier
- **Selective context**: Only include relevant files
- **Session splitting**: Suggest breaking large tasks into smaller sessions

#### Predictive Budgeting
- **Usage forecasting**: Predict monthly costs based on current patterns
- **Anomaly detection**: Alert on unusual token spikes
- **Efficiency scoring**: Rate your token efficiency vs baseline

#### Learning & Recommendations
- **Pattern analysis**: Identify wasteful behaviors
- **Optimization suggestions**: "You re-read config.js 15 times this session"
- **Best practices**: Suggest more efficient ways to accomplish tasks

### Tier 4: Community & Templates (Nice to Have)

#### Shared Resources
- **Hook library**: Pre-built hooks for common scenarios
- **Rule templates**: Battle-tested .cursorrules files
- **Skill templates**: Efficient task patterns
- **Prompt library**: Token-optimized prompt templates

#### Community Features
- **Efficiency leaderboard**: Anonymous benchmarking
- **Template sharing**: Share working configurations
- **Cost comparisons**: Model ROI data

## Specific Rail Ideas

### Hook-Based Rails

#### 1. File Read Budget Hook (`beforeReadFile`)
```javascript
// Block if:
// - File > 500KB
// - File already read twice in session
// - File type is blacklisted (.log, .lock, etc.)
// - Session file read count > 50
```

#### 2. Prompt Size Guardian (`beforeSubmitPrompt`)
```javascript
// Alert if:
// - Prompt > 10K tokens
// - Attachments > 5 files
// - Total size > 50K tokens
// Suggest: Remove attachments, use @web search, or split task
```

#### 3. Session Cost Tracker (`sessionStart`, `stop`)
```javascript
// Track per-session:
// - Model used
// - Total tokens
// - Files accessed
// - Success/failure
// - Calculate cost
```

#### 4. Smart Git Blocker (extends example from docs)
```javascript
// Block expensive operations:
// - git log with large history
// - reading entire git diff outputs
// Suggest: Use targeted git commands
```

### Rule-Based Optimizations

#### .cursorrules Templates

**Token Minimalist**:
```
- Never read files unless absolutely necessary
- Always ask before reading files > 100 lines
- Prefer targeted questions over broad exploration
- Use grep/search instead of file reads when possible
```

**Cost-Conscious Developer**:
```
- Use GPT-4o-mini for: formatting, simple edits, boilerplate
- Use Claude Sonnet 4.5 for: complex logic, architecture, debugging
- Never read: node_modules, .git, build outputs, logs
- Always verify file relevance before reading
```

**Aggressive Optimizer**:
```
- Maximum 10 file reads per request
- Maximum 3 tool calls per turn
- Always use most specific search queries
- Prefer code references over full file reads
```

### Skills for Token Efficiency

**Efficient Debugging**:
1. Ask user for error message
2. Search for error in codebase (1 search)
3. Read only the relevant file section (1 read)
4. Make targeted fix (1 edit)

**Smart Refactoring**:
1. Use grep to find all occurrences (1 search)
2. Read first occurrence for context (1 read)
3. Apply rename with search_replace (N edits, but efficient)

## Technical Implementation Ideas

### Extension Architecture

#### Data Collection Layer
- Hook scripts that log to SQLite/JSON
- File system watcher for Cursor storage
- VSCode extension API integration

#### Analysis Engine
- Token estimation algorithms
- Pattern recognition
- Anomaly detection
- Cost calculation

#### UI/UX Layer
- Status bar indicator (live cost)
- Dashboard panel (detailed metrics)
- Notification system (alerts)
- Settings panel (configure rails)

#### Control Layer
- Hook generator (create custom hooks)
- Rule injector (modify .cursorrules)
- Budget enforcer (block operations)

### Data Storage Strategy

#### Local Database (SQLite)
```sql
CREATE TABLE sessions (
  id TEXT PRIMARY KEY,
  start_time INTEGER,
  end_time INTEGER,
  model TEXT,
  total_tokens INTEGER,
  cost REAL,
  status TEXT
);

CREATE TABLE file_accesses (
  id INTEGER PRIMARY KEY,
  session_id TEXT,
  file_path TEXT,
  size INTEGER,
  timestamp INTEGER,
  operation TEXT,
  FOREIGN KEY (session_id) REFERENCES sessions(id)
);

CREATE TABLE prompts (
  id INTEGER PRIMARY KEY,
  session_id TEXT,
  prompt_text TEXT,
  token_count INTEGER,
  attachments TEXT,
  timestamp INTEGER,
  FOREIGN KEY (session_id) REFERENCES sessions(id)
);
```

#### Configuration Store (JSON)
```json
{
  "budgets": {
    "daily_token_limit": 100000,
    "session_token_limit": 10000,
    "warning_threshold": 0.8
  },
  "file_access": {
    "max_file_size": 500000,
    "max_reads_per_file": 3,
    "blacklist": ["*.log", "*.lock", "node_modules/**"]
  },
  "model_routing": {
    "simple_tasks": "gpt-4o-mini",
    "complex_tasks": "claude-sonnet-4.5"
  }
}
```

### Integration Points

#### VSCode Extension APIs
- `vscode.window.createStatusBarItem()` - Live cost display
- `vscode.window.createWebviewPanel()` - Dashboard
- `vscode.workspace.onDidChangeConfiguration()` - Settings
- `vscode.window.showWarningMessage()` - Alerts

#### Cursor Hook Integration
- Generate hooks dynamically based on user settings
- Monitor hook execution logs
- Parse hook outputs for metrics

#### File System Monitoring
- Watch Cursor storage directory
- Parse session logs
- Extract token usage data

## Metrics That Matter

### User-Facing Metrics
1. **Cost per Day**: Simple, actionable number
2. **Projected Monthly Cost**: Based on current usage
3. **Token Efficiency Score**: Tokens used / tasks completed
4. **Waste Detected**: Redundant operations, oversized reads
5. **Savings**: Tokens saved by rails

### Developer Metrics (for us)
1. File read patterns (optimize blocklists)
2. Prompt size distribution (calibrate limits)
3. Model usage patterns (routing algorithm)
4. Hook effectiveness (measure savings)
5. User behavior changes (before/after rails)

## Monetization Ideas (Future)

1. **Free Tier**: Basic tracking, simple rails
2. **Pro Tier**: Advanced analytics, custom hooks, predictions
3. **Team Tier**: Shared budgets, team analytics, policy enforcement
4. **Enterprise**: Custom rules, audit logs, admin controls

## Open Questions to Investigate

1. **Where exactly does Cursor store token usage data?**
   - Need to explore the workspace storage structure
   - Check for API endpoints or logs

2. **Can we intercept agent requests before they go to LLM?**
   - Hook into VSCode extension host
   - Monitor network requests?

3. **How accurate can token estimation be?**
   - Use tiktoken library
   - Model-specific tokenizers
   - Measure accuracy vs actual usage

4. **What's the latency impact of hooks?**
   - Benchmark hook execution time
   - Ensure <100ms overhead

5. **How do we handle Cursor updates?**
   - Monitor for API changes
   - Graceful degradation

6. **Legal/ToS considerations?**
   - Review Cursor's terms of service
   - Ensure we're not violating anything

## Success Metrics

### Phase 1 (MVP)
- Successfully track and display token usage
- Implement 3 basic rails (file size, read limit, prompt size)
- Reduce user's token usage by 20%

### Phase 2 (Full Feature)
- 10+ rail types available
- Smart model routing working
- Dashboard with actionable insights
- 100+ installs

### Phase 3 (Growth)
- 1000+ active users
- Proven 30%+ token reduction
- Community template library
- Featured on Cursor documentation

## Competitive Analysis

### Potential Competitors
- None currently exist (first mover advantage!)
- Generic LLM cost tracking tools (not Cursor-specific)

### Our Advantages
- Deep Cursor integration
- Hook-based real-time controls
- Focus on developer workflow
- Open source (community trust)

## Risk Mitigation

1. **Cursor API Changes**: Modular architecture, easy to update
2. **Performance Impact**: Efficient hooks, async processing
3. **User Adoption**: Clear value prop, easy setup
4. **Data Privacy**: All data stored locally, no telemetry
5. **Maintenance Burden**: Good documentation, automated tests
