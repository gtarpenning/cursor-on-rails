#!/bin/bash

# Experiment: Prompt Size Warner Rail
# Warns users about large prompts before submission

# Configuration
WARNING_THRESHOLD=10000  # characters (rough estimate ~2500 tokens)

# Read JSON input from stdin
json_input=$(cat)

# Create log directory if it doesn't exist
log_dir="$HOME/.cursor-on-rails/experiments/logs"
mkdir -p "$log_dir"

# Calculate prompt size (character count as rough estimate)
prompt_size=$(echo "$json_input" | wc -c)

# Extract number of attachments (basic counting)
attachment_count=$(echo "$json_input" | grep -o '"type"' | wc -l)

# Log the check
echo "[$(date '+%Y-%m-%d %H:%M:%S')] PROMPT_SIZE: $prompt_size chars, $attachment_count attachments" >> "$log_dir/rail-prompt-size.log"

# Check if prompt exceeds warning threshold
if [ "$prompt_size" -gt "$WARNING_THRESHOLD" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] WARNING: Large prompt ($prompt_size chars)" >> "$log_dir/rail-prompt-size.log"
    cat << EOF
{
  "continue": true,
  "user_message": "⚠️ Large prompt detected (~$prompt_size chars, ~$((prompt_size / 4)) estimated tokens). This may consume significant tokens. Consider:\n- Removing unnecessary attachments\n- Being more specific about what you need\n- Breaking this into smaller tasks\n\nProceed anyway?"
}
EOF
else
    cat << EOF
{
  "continue": true
}
EOF
fi

exit 0
