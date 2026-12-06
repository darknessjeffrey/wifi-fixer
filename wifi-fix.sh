#!/usr/bin/env bash
# Made by Lucifer
# Telegram: @LuciferXFighter
# wifi-fixer
# Problem: Wi-Fi will not connect, or the network list is empty.
# This script shows the current connection state, restarts
# NetworkManager, and lists the available networks so you can see
# whether your network is visible again.
#
# Usage:
#   ./wifi-fix.sh
#
# Requires: NetworkManager (nmcli) and sudo.

set -euo pipefail

if ! command -v nmcli >/dev/null 2>&1; then
    echo "nmcli not found. This script needs NetworkManager."
    exit 1
fi

echo "== Current Wi-Fi state =="
nmcli device status

echo
echo "== Restarting NetworkManager =="
sudo systemctl restart NetworkManager
sleep 3

echo
echo "== Wi-Fi state after restart =="
nmcli device status

echo
echo "== Available networks =="
nmcli device wifi list --rescan yes || nmcli device wifi list

echo
echo "To connect to a network, run: nmcli device wifi connect \"NETWORK_NAME\" password \"PASSWORD\""
