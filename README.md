# termux-keepalive

Keeps an Android mobile data connection from going idle by sending a
lightweight HTTP HEAD request at a fixed interval. No ads, no tracking.

## Setup
1. Install Termux from F-Droid (not Play Store).
2. Settings > Apps > Termux > Battery > Unrestricted.
3. In Termux:

    apt update && apt full-upgrade -y
    curl -O https://raw.githubusercontent.com/USERNAME/termux-keepalive/main/keepalive.sh
    chmod +x keepalive.sh
    ./keepalive.sh

## Options
    ./keepalive.sh 5                      # ping every 5s
    ./keepalive.sh 30 https://example.com # custom interval and target

Stop with Ctrl+C.

## Troubleshooting
"CANNOT LINK EXECUTABLE curl": packages are out of sync. Run
`apt update && apt full-upgrade -y` (use apt, not pkg, since pkg
depends on curl to test mirrors).

## Limits
Fixes idle-timeout drops only. It will not improve weak signal or
network congestion.# termux-keepalive