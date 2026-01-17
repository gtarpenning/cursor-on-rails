#!/bin/bash

# Experiment: Track file read operations
# Collects data about which files are being read, their size, and frequency

# Read JSON input from stdin
json_input=$(cat)

# Create timestamp
timestamp=$(date '+%Y-%m-%d %H:%M:%S')

# Create log directory if it doesn't exist
log_dir="$HOME/.cursor-on-rails/experiments/logs"
mkdir -p "$log_dir"

# Extract file path (basic parsing - in real implementation use jq)
file_path=$(echo "$json_input" | grep -o '"file_path":"[^"]*"' | cut -d'"' -f4)

# Get file size if file exists
if [ -f "$file_path" ]; then
    file_size=$(wc -c < "$file_path" 2>/dev/null || echo "0")
else
    file_size="0"
fi

# Log the file read with size
echo "[$timestamp] FILE_READ: $file_path (size: $file_size bytes)" >> "$log_dir/file-access.log"
echo "[$timestamp] FILE_READ_FULL: $json_input" >> "$log_dir/file-access-detailed.log"

# Allow the read to proceed
cat << EOF
{
  "permission": "allow"
}
EOF

exit 0
