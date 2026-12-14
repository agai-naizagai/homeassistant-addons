#!/bin/sh
set -e

CONFIG_PATH=/data/options.json

YTP_REMOVE_FILES=$(jq --raw-output '.YTP_REMOVE_FILES' $CONFIG_PATH)
export YTP_REMOVE_FILES="${YTP_REMOVE_FILES}"

YTP_DOWNLOAD_PATH=$(jq --raw-output '.YTP_DOWNLOAD_PATH' $CONFIG_PATH)
export YTP_DOWNLOAD_PATH="${YTP_DOWNLOAD_PATH}"

YTP_CONSOLE_ENABLED=$(jq --raw-output '.YTP_CONSOLE_ENABLED' $CONFIG_PATH)
export YTP_CONSOLE_ENABLED="${YTP_CONSOLE_ENABLED}"

YTP_BROWSER_ENABLED=$(jq --raw-output '.YTP_BROWSER_ENABLED' $CONFIG_PATH)
export YTP_BROWSER_ENABLED="${YTP_BROWSER_ENABLED}"

# Force clean base path for direct access
export YTP_BASE_PATH="/"
echo "YTP_BASE_PATH: ${YTP_BASE_PATH}"

# Start nginx (simple reverse proxy only)
nginx

/opt/python/bin/python /app/app/main.py --ytp-process
