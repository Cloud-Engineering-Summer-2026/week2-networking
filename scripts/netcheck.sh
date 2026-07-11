#!/bin/bash
# netcheck.sh - Network connectivity diagnostic
# Week 2 - Cloud Accelerator
# Author: Micah Ade Cedar

set -euo pipefail

SEPARATOR="=================================================="
TARGET=${1:-"google.com"}

echo "$SEPARATOR"
echo " NETWORK DIAGNOSTIC REPORT"
echo " Target: $TARGET"
echo " Generated: $(date)"
echo "$SEPARATOR"

#--- Layer 3: Network-----------------------------------------
echo ""
echo "[ LAYER 3 - NETWORK ]"
echo " Local IP: "
ip -br addr show scope global

echo ""
echo "Ping test(4 packets): "
ping -c 4 "$TARGET" | tail -2

#--- Layer 4: Transport-----------------------------------------
echo ""
echo "[ LAYER 4 - TRANSPORT ]"
echo " Listening Ports: "
ss -tuln | grep "LISTEN"

echo ""
echo "Port 80(HTTP): "
nc -zv "$TARGET" 80 2>&1 || echo "Port 80 unreachable"

echo ""
echo "Port 443(HTTPS): "
nc -zv "$TARGET" 443 2>&1 || echo "Port 443 unreachable"

#--- Layer 7: Application-----------------------------------------
echo ""
echo "[ LAYER 7 - APPILCATION ]"
echo " DNS Resolution: "
dig +short "$TARGET" | head -5

echo ""
curl -sI "https://$TARGET" | head -5

echo ""
echo "$SEPARATOR"
echo " END OF REPORT"
echo "$SEPARATOR"
