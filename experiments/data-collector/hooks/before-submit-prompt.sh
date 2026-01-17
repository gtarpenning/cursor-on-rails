#!/bin/bash

# Experiment: Track prompt submissions
# Collects data about prompt size, attachments, and content patterns

# Read JSON input from stdin
json_input=$(cat)

# Create timestamp
timestamp=$(date '+%Y-%m-%d %H:%M:%S')

# Create log directory if it doesn't exist
log_dir="$HOME/.cursor-on-rails/experiments/logs"
mkdir -p "$log_dir"

# Extract prompt length (character count as rough estimate)
prompt_length=$(echo "$json_input" | wc -c)

# Log the prompt submission
echo "[$timestamp] PROMPT_SUBMIT: length=$prompt_length chars" >> "$log_dir/prompts.log"
echo "[$timestamp] PROMPT_FULL: $json_input" >> "$log_dir/prompts-detailed.log"

# Allow the prompt to proceed
cat << EOF
{
  "continue": true
}
EOF

exit 0
