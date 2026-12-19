#!/bin/bash
set -euo pipefail

echo "This script will update and upgrade your system packages."

sudo apt update -y && sudo apt upgrade -y

echo "System packages updated and upgraded successfully."