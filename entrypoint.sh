#!/bin/bash
set -e

# Check if PROXY_USER and PROXY_PASSWORD are set
if [ -z "$PROXY_USER" ] || [ -z "$PROXY_PASSWORD" ]; then
    echo "Error: PROXY_USER and PROXY_PASSWORD environment variables must be set."
    exit 1
fi

# Create the user if it doesn't exist
if ! id "$PROXY_USER" &>/dev/null; then
    useradd -M -s /usr/sbin/nologin "$PROXY_USER"
    echo "$PROXY_USER:$PROXY_PASSWORD" | chpasswd
    echo "User '$PROXY_USER' created."
else
    echo "User '$PROXY_USER' already exists. Updating password."
    echo "$PROXY_USER:$PROXY_PASSWORD" | chpasswd
fi

echo "Starting Dante SOCKS5 server..."
exec /usr/sbin/danted -f /etc/danted.conf
