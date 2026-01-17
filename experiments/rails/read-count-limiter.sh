#!/bin/bash

# Experiment: Read Count Limiter Rail
# Prevents reading the same file too many times in one session

# Configuration
MAX_READS_PER_FILE=3
STATE_FILE="$HOME/.cursor-on-rails/experiments/state/read-counts.txt"

# Read JSON input from stdin
json_input=$(cat)

# Create state directory if it doesn't exist
mkdir -p "$(dirname "$STATE_FILE")"

# Create log directory if it doesn't exist
log_dir="$HOME/.cursor-on-rails/experiments/logs"
mkdir -p "$log_dir"

# Extract file path
file_path=$(echo "$json_input" | grep -o '"file_path":"[^"]*"' | cut -d'"' -f4)

# Count how many times this file has been read
read_count=$(grep -c "^$file_path$" "$STATE_FILE" 2>/dev/null || echo "0")

# Log the check
echo "[$(date '+%Y-%m-%d %H:%M:%S')] READ_COUNT: $file_path (count: $read_count)" >> "$log_dir/rail-read-count.log"

# Increment read count
echo "$file_path" >> "$STATE_FILE"

# Check if file has been read too many times
if [ "$read_count" -ge "$MAX_READS_PER_FILE" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] BLOCKED: $file_path (read $read_count times)" >> "$log_dir/rail-read-count.log"
    cat << EOF
{
  "permission": "ask",
  "user_message": "File $file_path has already been read $read_count times in this session. Reading it again?",
  "agent_message": "This file has been read multiple times already ($read_count). Consider whether you really need to read it again, or if you can use information from previous reads."
}
EOF
else
    cat << EOF
{
  "permission": "allow"
}
EOF
fi

exit 0
