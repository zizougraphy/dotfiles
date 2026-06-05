#!/bin/bash

# 1. Kill existing processes
pkill waybar
pkill swaync

# 2. Wait a tiny bit to ensure they have released their sockets/ports
# sleep 0.5

# 3. Start Waybar and SwayNC detached
waybar >/dev/null 2>&1 &
swaync >/dev/null 2>&1 &

# 4. Disown allows the terminal to close without killing the apps
disown
