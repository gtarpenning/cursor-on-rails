# Rails Experiments

## Purpose

Test different "rails" (controls/limits) to see which are effective at reducing token usage without being too annoying.

## Available Rails

### 1. File Size Limiter (`file-size-limiter.sh`)

**What it does**: Blocks reading files over 512 KB

**Use case**: Prevent agent from reading massive files (logs, builds, etc.)

**Expected impact**: 
- High token savings on large files
- Low annoyance (rarely need entire large files)

### 2. Prompt Size Warner (`prompt-size-warner.sh`)

**What it does**: Warns before submitting prompts over ~10K characters

**Use case**: Make users aware when they're about to send a large prompt

**Expected impact**:
- Medium token savings (if users adjust)
- Medium annoyance (warnings can be ignored)

### 3. Read Count Limiter (`read-count-limiter.sh`)

**What it does**: Asks permission after reading same file 3+ times

**Use case**: Prevent redundant file reads in same session

**Expected impact**:
- Medium token savings (depends on usage patterns)
- Medium-high annoyance (might interrupt flow)

## Testing a Rail

### Setup

1. Choose a rail to test
2. Update your `hooks.json` to include it:

```json
{
  "version": 1,
  "hooks": {
    "beforeReadFile": [
      {
        "command": "./experiments/rails/file-size-limiter.sh"
      }
    ]
  }
}
```

3. Make executable and restart Cursor:

```bash
chmod +x experiments/rails/file-size-limiter.sh
# Restart Cursor
```

### Measurement

For each rail, track:

1. **Token Savings**
   - Baseline usage (without rail)
   - Usage with rail
   - Percentage saved

2. **Effectiveness**
   - How many times did it trigger?
   - How many were false positives (blocked unnecessarily)?
   - How many were true positives (saved tokens)?

3. **UX Impact**
   - How annoying was it? (1-10 scale)
   - Did it interrupt your flow?
   - Would you keep it enabled?

### Analysis Template

Create a file: `experiments/rails/RAIL_NAME_findings.txt`

```
Rail: File Size Limiter
Test Period: Jan 17-24, 2026
Projects Tested: cursor-on-rails, my-app

Metrics:
- Times triggered: 15
- False positives: 2 (needed to read package-lock.json)
- True positives: 13 (prevented reading logs, builds)
- Estimated tokens saved: ~50,000

UX Impact:
- Annoyance level: 3/10
- False positives were easy to override
- Mostly blocked files I didn't need anyway

Recommendations:
- Keep this rail
- Maybe increase threshold to 1MB
- Add common files to automatic allowlist (package.json, etc.)
```

## Testing Strategy

### Week 1: Individual Rails
- Day 1-2: File size limiter only
- Day 3-4: Prompt size warner only
- Day 5-6: Read count limiter only
- Day 7: No rails (baseline comparison)

### Week 2: Combined Rails
- Test all three together
- Measure compounding effects
- Identify conflicts or issues

## Creating New Rails

### Template

```bash
#!/bin/bash

# Experiment: [Rail Name]
# [Description]

# Configuration
CONFIG_VALUE=1000

# Read JSON input
json_input=$(cat)

# Create log directory
log_dir="$HOME/.cursor-on-rails/experiments/logs"
mkdir -p "$log_dir"

# Extract data from JSON
# (use proper JSON parsing in production)

# Log the check
echo "[$(date '+%Y-%m-%d %H:%M:%S')] [RAIL_NAME]: ..." >> "$log_dir/rail-name.log"

# Apply rail logic
if [ condition ]; then
    # Block or warn
    cat << EOF
{
  "permission": "deny",
  "user_message": "...",
  "agent_message": "..."
}
EOF
else
    # Allow
    cat << EOF
{
  "permission": "allow"
}
EOF
fi

exit 0
```

### Rail Ideas to Test

**Session Budget Rail**:
- Track tokens used in session
- Block after threshold
- Use `sessionStart` and `stop` hooks

**File Type Blocker**:
- Block certain file types (logs, locks, builds)
- Use `beforeReadFile` hook
- Maintain allowlist/blocklist

**Smart Model Router**:
- Analyze prompt complexity
- Suggest cheaper model for simple tasks
- Use `beforeSubmitPrompt` hook

**Context Window Manager**:
- Trigger early compaction
- Suggest removing attachments
- Use `preCompact` hook

## Expected Results

Based on the brainstorming doc, we expect:

**Most Effective**:
1. File size limiter (huge wins on large files)
2. File type blocker (prevent reading useless files)

**Medium Effectiveness**:
3. Read count limiter (depends on usage)
4. Prompt size warner (requires user action)

**Advanced (Phase 2)**:
5. Session budget (needs token tracking)
6. Smart model router (needs complexity analysis)

## Next Steps

1. Test each rail individually
2. Measure effectiveness
3. Document findings
4. Choose best rails for MVP
5. Refine based on feedback
