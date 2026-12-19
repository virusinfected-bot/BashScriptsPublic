#!/bin/bash
set -euo pipefail

section() {
    printf '\n========== %s ==========\n' "$1"
}

filter_processes() {
    local pattern="$1"

    ps -eo user,pid,ppid,comm | grep -Ei "$pattern" || {
        local status=$?

        if [[ "$status" -eq 1 ]]; then
            printf '[*] No matching processes found.\n'
        else
            return "$status"
        fi
    }
}

# System and user information
section "System Information"

hostname
uname -a
id
groups

# Active user sessions
section "Active User Sessions"

w
who

# Process inventory
section "Process Inventory"

ps -eo user,pid,ppid,comm

# Remote access and file transfer
section "Remote Access Processes"

filter_processes '[[:space:]](ssh|sshd|scp|sftp|rsync|telnet|ftp|rdesktop|xfreerdp)$'

# Privilege management
section "Privilege Management Processes"

filter_processes '[[:space:]](sudo|su|passwd)$'

# Network utilities
section "Network Utilities"

filter_processes '[[:space:]](curl|wget)$'

# Database clients
section "Database Clients"

filter_processes '[[:space:]](mysql|psql|mongo|mongosh)$'

# Cloud administration
section "Cloud Administration"

filter_processes '[[:space:]](aws|az|gcloud|kubectl)$'

# Network socket inventory
section "Listening Ports"

ss -tulnp

section "Network Connections"

ss -tunp

# File capability audit
section "File Capabilities"

if command -v getcap >/dev/null 2>&1; then

    directories=(
        /usr/bin
        /usr/sbin
        /usr/local/bin
        /usr/local/sbin
    )

    for directory in "${directories[@]}"; do
        if [[ -d "$directory" ]]; then
            printf '\n[+] Checking %s\n' "$directory"

            if ! getcap -r "$directory"; then
                printf '[-] Capability audit incomplete.\n' >&2
            fi
        fi
    done

else
    printf '[-] getcap is not installed.\n'
fi

section "Audit Complete"
