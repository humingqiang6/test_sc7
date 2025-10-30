#!/bin/bash

# Function to check if a number is even
is_even() {
    local number=$1
    
    if [ $# -eq 0 ]; then
        echo "Usage: is_even <number>"
        return 1
    fi
    
    # Check if the number is divisible by 2
    if [ $((number % 2)) -eq 0 ]; then
        echo "$number is even"
        return 0
    else
        echo "$number is odd"
        return 1
    fi
}

# Example usage:
# is_even 4  # Output: 4 is even
# is_even 7  # Output: 7 is odd