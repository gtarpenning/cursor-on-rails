#!/bin/bash

# Experiment: Track agent loop completion
# Collects data about success/failure rates and loop counts

# Read JSON input from stdin
json_input=$(cat)

# Create timestamp
timestamp=$(date '+%Y-%m-%d %H:%M:%S')

# Create log directory if it doesn't exist
log_dir="$HOME/.cursor-on-rails/experiments/logs"
mkdir -p "$log_dir"

# Log the stop event
echo "[$timestamp] STOP: $json_input" >> "$log_dir/stop-events.log"

# No follow-up message for experiment - just observe
exit 0
