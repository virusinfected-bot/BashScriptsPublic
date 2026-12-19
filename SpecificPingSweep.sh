#!/bin/bash

set -euo pipefail

read -rp "Enter the network prefix (e.g. 192.168.1): " TARGET_NET

echo "Starting reconnaissance on $TARGET_NET.0/24..."

echo "Performing ping sweep..."

for ip in {1..254}; do
    if ping -c 1 -W 1 "$TARGET_NET.$ip" &>/dev/null; then
        echo "[+] $TARGET_NET.$ip is up"
    fi
done

echo "Ping sweep completed."