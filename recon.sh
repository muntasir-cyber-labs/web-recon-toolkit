#!/bin/bash

TARGET=$1

if [ -z "$TARGET" ]; then
    echo "Usage: ./recon.sh <domain>"
    exit 1
fi

echo "[+] Starting Web Recon Toolkit"
echo "[+] Target: $TARGET"
echo "===================================="

# Technology Fingerprinting
echo "[*] Running WhatWeb scan..."
whatweb $TARGET > tech-$TARGET.txt

# Basic Curl Headers
echo "[*] Fetching HTTP headers..."
curl -I $TARGET > headers-$TARGET.txt

# Directory Discovery
echo "[*] Running directory discovery..."
ffuf -u $TARGET/FUZZ -w /usr/share/wordlists/dirb/common.txt -o dirs-$TARGET.json

# Nmap Scan
echo "[*] Running Nmap port scan..."
nmap -sV -T4 -Pn $TARGET -oN nmap-$TARGET.txt

echo "[+] Recon complete!"
echo "[+] Reports saved: tech-$TARGET.txt, headers-$TARGET.txt, dirs-$TARGET.json, nmap-$TARGET.txt"


