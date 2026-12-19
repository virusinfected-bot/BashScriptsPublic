#!/bin/bash
set -euo pipefail

SUBNET="192.168.1"
for ip in {1..254}; do
  ping -c 1 -W 1 "$SUBNET.$ip" &> /dev/null && echo "$SUBNET.$ip is up"
done

echo "Ping sweep completed."