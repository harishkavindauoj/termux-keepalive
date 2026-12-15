# termux-keepalive

Keeps an Android mobile data connection from going idle by sending a
lightweight HTTP HEAD request at a fixed interval. No ads, no tracking.

## Setup

1. Install Termux from F-Droid (not Play Store).
2. Settings > Apps > Termux > Battery > Unrestricted.
3. In Termux, update packages first:

```
apt update && apt full-upgrade -y
```

4. Then download and start the script:

```
curl -fsSLO https://raw.githubusercontent.com/harishkavindauoj/termux-keepalive/main/keepalive.sh && chmod +x keepalive.sh && ./keepalive.sh
```

You should see an `ok` line every 10 seconds.

## Run it again later

```
./keepalive.sh
```

## Options

Ping every 5 seconds:

```
./keepalive.sh 5
```

Custom interval and target:

```
./keepalive.sh 30 https://example.com
```

Stop with Ctrl+C.

## Troubleshooting

**"CANNOT LINK EXECUTABLE curl"**: packages are out of sync. Run:

```
apt update && apt full-upgrade -y
```

Use `apt`, not `pkg`, since `pkg` depends on curl to test mirrors.

**Stops when the screen is off**: check that Termux battery usage is
set to Unrestricted.

## Limits

Fixes idle-timeout drops only. It will not improve weak signal or
network congestion.

## License

MIT