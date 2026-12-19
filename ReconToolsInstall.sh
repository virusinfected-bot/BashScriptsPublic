#!/bin/bash
set -euo pipefail

sudo apt update -y && sudo apt upgrade -y

sudo apt install -y nmap net-tools && echo "Nmap and Net-tools installed successfully." || echo "Failed to install Nmap and Net-tools."

sudo apt install -y subfinder && echo "Subfinder installed successfully." || echo "Failed to install Subfinder."

sudo apt install -y gobuster && echo "Gobuster installed successfully." || echo "Failed to install Gobuster."

sudo apt install -y nikto && echo "Nikto installed successfully." || echo "Failed to install Nikto."

sudo apt install -y sqlmap && echo "SQLmap installed successfully." || echo "Failed to install SQLmap."

sudo apt install -y hydra && echo "Hydra installed successfully." || echo "Failed to install Hydra."

sudo apt install -y john && echo "John the Ripper installed successfully." || echo "Failed to install John the Ripper."

sudo apt install -y metasploit-framework && echo "Metasploit Framework installed successfully." || echo "Failed to install Metasploit Framework."

sudo apt install -y wireshark && echo "Wireshark installed successfully." || echo "Failed to install Wireshark."

sudo apt install -y searchsploit && echo "Searchsploit installed successfully." || echo "Failed to install Searchsploit."

sudo apt install -y httpx && echo "httpx installed successfully." || echo "Failed to install httpx."

sudo apt install -y gau && echo "Gau installed successfully." || echo "Failed to install Gau."

sudo apt install -y amass && echo "Amass installed successfully." || echo "Failed to install Amass."

echo "Reconnaissance tools installed successfully."

echo "Please note that some tools may require additional configuration or setup before use."