#!/bin/bash

# Experiment: Track agent responses
# Collects data about response size and patterns

# Read JSON input from stdin
json_input=$(cat)

# Create timestamp
timestamp=$(date '+%Y-%m-%d %H:%M:%S')

# Create log directory if it doesn't exist
log_dir="$HOME/.cursor-on-rails/experiments/logs"
mkdir -p "$log_dir"

# Extract response length
response_length=$(echo "$json_input" | wc -c)

# Log the agent response
echo "[$timestamp] AGENT_RESPONSE: length=$response_length chars" >> "$log_dir/responses.log"

# No output needed for afterAgentResponse hook
exit 0
