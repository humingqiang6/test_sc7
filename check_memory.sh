#!/bin/bash

# Script to check system memory usage and save to a randomly named .sh file

# Function to generate a random filename
generate_random_name() {
    local random_name="memory_check_$(date +%s%N | cut -b10-15).sh"
    echo "$random_name"
}

# Get memory usage information
get_memory_info() {
    echo "#!/bin/bash"
    echo "# Memory usage information generated on $(date)"
    echo ""
    echo "# Memory usage summary:"
    free -h
    echo ""
    echo "# Detailed memory information:"
    cat /proc/meminfo
    echo ""
    echo "# Memory usage by process (top 10):"
    ps aux --sort=-%mem | head -11
}

# Generate random filename
RANDOM_FILENAME=$(generate_random_name)

# Write memory information to the randomly named file
get_memory_info > "/workspace/$RANDOM_FILENAME"

# Make the file executable
chmod +x "/workspace/$RANDOM_FILENAME"

echo "Memory usage information saved to: /workspace/$RANDOM_FILENAME"