#!/bin/bash

# Experiment: Track session end events
# Collects data about session duration, status, and metrics

# Read JSON input from stdin
json_input=$(cat)

# Create timestamp
timestamp=$(date '+%Y-%m-%d %H:%M:%S')

# Create log directory if it doesn't exist
log_dir="$HOME/.cursor-on-rails/experiments/logs"
mkdir -p "$log_dir"

# Log the session end
echo "[$timestamp] SESSION_END: $json_input" >> "$log_dir/sessions.log"

# Fire and forget - no output needed
exit 0
