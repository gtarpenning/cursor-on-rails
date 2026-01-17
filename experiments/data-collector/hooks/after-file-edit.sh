#!/bin/bash

# Experiment: Track file edit operations
# Collects data about which files are being edited and the size of edits

# Read JSON input from stdin
json_input=$(cat)

# Create timestamp
timestamp=$(date '+%Y-%m-%d %H:%M:%S')

# Create log directory if it doesn't exist
log_dir="$HOME/.cursor-on-rails/experiments/logs"
mkdir -p "$log_dir"

# Log the file edit
echo "[$timestamp] FILE_EDIT: $json_input" >> "$log_dir/file-edits.log"

# No output needed for afterFileEdit hook
exit 0
