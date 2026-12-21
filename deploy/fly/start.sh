#!/bin/sh
set -e

if [ -z "$LICHESS_BOT_TOKEN" ]; then
    echo "ERROR: LICHESS_BOT_TOKEN environment variable is not set." >&2
    exit 1
fi

sed -i "s|YOUR_API_TOKEN|$LICHESS_BOT_TOKEN|g" /lichess-bot/config.yml

echo "Starting Eryndov Lichess Bot..."
exec python3 lichess-bot.py
