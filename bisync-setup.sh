#!/bin/bash

# Bisync Initial Setup Script
# One-time operation: downloads everything from Dropbox to local directories.
# This uses --resync which forces a full sync from scratch.
#
# Usage: Edit the REMOTES array below with your own rclone remote names.

set -euo pipefail

RCLONE="/usr/local/bin/rclone"
BASE_DIR="$HOME/CloudStorage"
FILTER_FILE="$BASE_DIR/rclone/bisync-filters.txt"
LOG_DIR="$BASE_DIR/rclone/logs"

# Add your rclone remote names here (as configured via `rclone config`)
REMOTES=("dropbox-personal" "dropbox-work")

mkdir -p "$LOG_DIR"

# Kill any existing rclone mount processes
pkill -f "rclone mount" 2>/dev/null || true

for REMOTE in "${REMOTES[@]}"; do
    LOCAL_DIR="$BASE_DIR/$REMOTE"
    mkdir -p "$LOCAL_DIR"

    # Unmount any existing FUSE mount
    umount "$LOCAL_DIR" 2>/dev/null || true

    echo "Starting initial bisync for $REMOTE..."
    $RCLONE bisync "$REMOTE:" "$LOCAL_DIR" \
        --resync \
        --filters-file "$FILTER_FILE" \
        --verbose \
        --log-file "$LOG_DIR/bisync-setup-$REMOTE.log" \
        2>&1 | tail -5
    echo ""
done

echo "Initial bisync complete. Check logs in $LOG_DIR for details."
