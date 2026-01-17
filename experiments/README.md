# Experiments

This directory contains prototypes and experiments for Phase 1 of development.

## Purpose

Before building the full extension, we're experimenting with:
1. **Data Collection**: Understanding what data Cursor provides
2. **Token Estimation**: Accurate token counting
3. **Rails**: Testing different optimization strategies
4. **Storage Parsing**: Reading Cursor's local data

## Structure

```
experiments/
├── data-collector/      # Hook-based data collection
│   ├── hooks/          # Experimental hook scripts
│   └── hooks.json      # Hook configuration
├── cursor-storage/     # Parse Cursor's local storage
├── token-estimator/    # Token counting experiments
└── rails/              # Prototype rail implementations
```

## Running Experiments

### 1. Data Collection Experiment

Create hooks to collect comprehensive agent usage data:

```bash
cd data-collector
# Copy hooks.json to your Cursor hooks location
cp hooks.json ~/.cursor/hooks.json
# Or project-specific:
# cp hooks.json <your-project>/.cursor/hooks.json

# Make hooks executable
chmod +x hooks/*.sh

# Restart Cursor
# Use Cursor normally for a few days
# Check collected data
```

### 2. Token Estimation Experiment

Test token counting accuracy:

```bash
cd token-estimator
npm install tiktoken
node estimate.js
```

### 3. Rails Experiment

Test different optimization strategies:

```bash
cd rails
# Copy experimental rails to Cursor hooks
# Monitor token usage before and after
```

## Data Privacy

⚠️ **Important**: The `data/` directories may contain sensitive information from your actual Cursor usage. They are gitignored by default.

Never commit:
- Actual prompts or code from your projects
- Personal information
- API keys or secrets
- Proprietary code

## Findings

Document your findings in `EXPERIMENT_FINDINGS.md` (create when you have results).

Structure:
```markdown
# Experiment Findings

## Data Collection
- What data is available?
- What's missing?
- Data quality/accuracy

## Token Estimation
- Accuracy vs actual usage
- Performance impact
- Edge cases

## Rails
- Which rails are effective?
- Token savings per rail
- UX impact (annoyance factor)

## Recommendations
- What should be in MVP?
- What doesn't work?
- Technical challenges
```

## Next Steps

After experimentation phase:
1. Document findings
2. Choose MVP features
3. Design extension architecture
4. Move to Phase 2 (MVP Development)
