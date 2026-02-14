#!/bin/bash

# Bisync Regular Sync Script
# Runs bi-directional sync for all configured Dropbox accounts.
# Designed to be called periodically by launchd.
#
# Usage: Edit the REMOTES array below with your own rclone remote names.

RCLONE="/usr/local/bin/rclone"
BASE_DIR="$HOME/CloudStorage"
FILTER_FILE="$BASE_DIR/rclone/bisync-filters.txt"
LOG_DIR="$BASE_DIR/rclone/logs"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

# Add your rclone remote names here (as configured via `rclone config`)
REMOTES=("dropbox-personal" "dropbox-work")

mkdir -p "$LOG_DIR"

echo "[$TIMESTAMP] Starting bisync run" >> "$LOG_DIR/bisync.log"

for REMOTE in "${REMOTES[@]}"; do
    $RCLONE bisync "$REMOTE:" "$BASE_DIR/$REMOTE" \
        --filters-file "$FILTER_FILE" \
        --log-file "$LOG_DIR/bisync.log" \
        --resilient \
        --recover \
        --conflict-resolve newer \
        2>&1
done

exit 0
