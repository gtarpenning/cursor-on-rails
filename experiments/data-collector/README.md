# Data Collector Experiment

## Purpose

Collect comprehensive data about Cursor agent operations to understand:
- What events occur during agent sessions
- What data is available from hooks
- Frequency and patterns of operations
- Baseline for token usage estimation

## Setup

### Install Hooks

**Option 1: Project-specific (recommended for testing)**
```bash
# Copy hooks to your test project
mkdir -p <your-test-project>/.cursor/hooks
cp hooks.json <your-test-project>/.cursor/hooks.json
cp -r hooks/ <your-test-project>/.cursor/hooks/
chmod +x <your-test-project>/.cursor/hooks/*.sh
```

**Option 2: Global (affects all projects)**
```bash
# Copy hooks to global Cursor config
mkdir -p ~/.cursor/hooks
cp hooks.json ~/.cursor/hooks.json
cp -r hooks/ ~/.cursor/hooks/
chmod +x ~/.cursor/hooks/*.sh
```

### Restart Cursor

After installing hooks, restart Cursor for them to take effect.

## Data Collection

### Where Data is Stored

Logs are written to: `~/.cursor-on-rails/experiments/logs/`

Files created:
- `sessions.log` - Session start/end events
- `file-access.log` - File read operations (summary)
- `file-access-detailed.log` - File read operations (full JSON)
- `file-edits.log` - File edit operations
- `prompts.log` - Prompt submissions (summary)
- `prompts-detailed.log` - Prompt submissions (full JSON)
- `responses.log` - Agent responses
- `stop-events.log` - Agent loop completions

### What Gets Logged

Each log entry includes:
- Timestamp
- Event type
- JSON payload from Cursor

**Privacy Note**: Logs may contain:
- Your code/prompts
- File paths from your projects
- Session IDs

These are stored locally only. Do not commit logs to git.

## Running the Experiment

1. **Install hooks** (see Setup above)
2. **Use Cursor normally** for 3-7 days
3. **Perform various tasks**:
   - Simple edits
   - Complex features
   - Bug fixes
   - Refactoring
   - Documentation
4. **Collect data** regularly

## Analysis

After collecting data, analyze:

### 1. Session Patterns
```bash
# Count total sessions
grep "SESSION_START" ~/.cursor-on-rails/experiments/logs/sessions.log | wc -l

# View session durations (from sessionEnd events)
grep "duration_ms" ~/.cursor-on-rails/experiments/logs/sessions.log
```

### 2. File Access Patterns
```bash
# Most frequently read files
grep "FILE_READ:" ~/.cursor-on-rails/experiments/logs/file-access.log | \
  awk -F': ' '{print $3}' | \
  awk '{print $1}' | \
  sort | uniq -c | sort -rn | head -20

# Large files being read
grep "FILE_READ:" ~/.cursor-on-rails/experiments/logs/file-access.log | \
  awk -F'size: ' '{print $2}' | \
  awk '{print $1}' | \
  sort -rn | head -20
```

### 3. Prompt Patterns
```bash
# Average prompt size
grep "length=" ~/.cursor-on-rails/experiments/logs/prompts.log | \
  awk -F'length=' '{print $2}' | \
  awk '{print $1}' | \
  awk '{sum+=$1; count++} END {print sum/count}'

# Large prompts (potential optimization targets)
grep "length=" ~/.cursor-on-rails/experiments/logs/prompts.log | \
  awk -F'length=' '{print $2}' | \
  awk '{print $1}' | \
  sort -rn | head -20
```

## Questions to Answer

Use the collected data to answer:

1. **What data is available?**
   - What fields does each hook provide?
   - Is token usage data available?
   - Can we track model selection?

2. **What are common patterns?**
   - Which files get read repeatedly?
   - How large are typical prompts?
   - How many file reads per session?

3. **What's wasteful?**
   - Redundant file reads
   - Oversized file reads
   - Bloated prompts

4. **What should we optimize?**
   - Which operations consume most tokens?
   - Where are quick wins?
   - What rails would be most effective?

## Expected Findings

Based on the hook documentation, we should see:

**sessionStart**:
```json
{
  "session_id": "...",
  "is_background_agent": false,
  "composer_mode": "agent"
}
```

**beforeReadFile**:
```json
{
  "file_path": "/absolute/path/to/file",
  "content": "...",
  "attachments": [...]
}
```

**beforeSubmitPrompt**:
```json
{
  "prompt": "user prompt text",
  "attachments": [
    {
      "type": "file",
      "filePath": "/path"
    }
  ]
}
```

## Next Steps

1. Run experiment for 3-7 days
2. Analyze logs
3. Document findings in `EXPERIMENT_FINDINGS.md`
4. Use findings to design MVP features
5. Test token estimation accuracy against real usage

## Cleanup

When experiment is complete:

```bash
# Remove hooks
rm ~/.cursor/hooks.json
rm -rf ~/.cursor/hooks/

# Or for project-specific:
rm <project>/.cursor/hooks.json
rm -rf <project>/.cursor/hooks/

# Keep logs for analysis (they're gitignored)
# Or delete if not needed:
# rm -rf ~/.cursor-on-rails/experiments/logs/
```

## Notes

- Hooks execute synchronously and can add latency
- Keep hook scripts fast (<100ms)
- For this experiment, logging is acceptable
- In production, we'll need more efficient data collection
