#!/bin/bash

set -euo pipefail

read -p "Enter the target IP address: " TARGET_IP

echo "Starting reconnaissance on $TARGET_IP..."

# Perform a ping sweep
echo "Performing ping sweep..."
for ip in {1..254}; do
    ping -c 1 -W 1 "$TARGET_IP.$ip" &> /dev/null && echo "$TARGET_IP.$ip is up"
done

echo "Ping sweep completed."
