#!/bin/bash

# Experiment: File Size Limiter Rail
# Blocks reading of files over a certain size threshold

# Configuration
MAX_FILE_SIZE=524288  # 512 KB in bytes

# Read JSON input from stdin
json_input=$(cat)

# Create log directory if it doesn't exist
log_dir="$HOME/.cursor-on-rails/experiments/logs"
mkdir -p "$log_dir"

# Extract file path (use jq for proper parsing in production)
file_path=$(echo "$json_input" | grep -o '"file_path":"[^"]*"' | cut -d'"' -f4)

# Get file size if file exists
if [ -f "$file_path" ]; then
    file_size=$(wc -c < "$file_path" 2>/dev/null || echo "0")
else
    file_size="0"
fi

# Log the check
echo "[$(date '+%Y-%m-%d %H:%M:%S')] SIZE_CHECK: $file_path ($file_size bytes)" >> "$log_dir/rail-file-size.log"

# Check if file exceeds limit
if [ "$file_size" -gt "$MAX_FILE_SIZE" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] BLOCKED: $file_path ($file_size bytes exceeds $MAX_FILE_SIZE)" >> "$log_dir/rail-file-size.log"
    cat << EOF
{
  "permission": "deny",
  "user_message": "File $file_path is too large ($file_size bytes). Consider reading a specific section or using grep instead.",
  "agent_message": "The file '$file_path' exceeds the size limit ($MAX_FILE_SIZE bytes). Please ask the user which specific part of the file they need, or use grep/search to find relevant sections."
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
