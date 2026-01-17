#!/bin/bash

# Experiment: Track session start events
# Collects data about when sessions begin and their configuration

# Read JSON input from stdin
json_input=$(cat)

# Create timestamp
timestamp=$(date '+%Y-%m-%d %H:%M:%S')

# Create log directory if it doesn't exist
log_dir="$HOME/.cursor-on-rails/experiments/logs"
mkdir -p "$log_dir"

# Log the session start
echo "[$timestamp] SESSION_START: $json_input" >> "$log_dir/sessions.log"

# Allow session to continue
cat << EOF
{
  "continue": true
}
EOF

exit 0
