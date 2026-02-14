# rclone-multi-dropbox

Sync multiple Dropbox accounts on macOS using rclone bisync and launchd. Full offline local copies, no Dropbox app needed.

## Setup

1. Install rclone from [rclone.org](https://rclone.org/downloads/) (not Homebrew)
2. Configure your Dropbox remotes: `rclone config`
3. Copy the scripts to `~/CloudStorage/rclone/`
4. Edit the `REMOTES` array in both `bisync-setup.sh` and `bisync-sync.sh`
5. Run the initial sync: `./bisync-setup.sh`
6. Update paths in `com.user.rclone.bisync.plist` and copy to `~/Library/LaunchAgents/`
7. Load the agent: `launchctl load ~/Library/LaunchAgents/com.user.rclone.bisync.plist`

See the [blog post](https://arnovanwyk.com/posts/20260214_multiple_dropbox_rclone) for a full walkthrough.
