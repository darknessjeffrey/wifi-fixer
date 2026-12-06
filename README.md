# wifi-fixer

## The problem
Wi-Fi will not connect, or the network list comes up empty, and you don't know whether the problem is your network or your computer.

## What it does
Shows the current Wi-Fi state, restarts NetworkManager, then lists the available networks so you can see whether your network is visible again.

## Requirements
- Linux with NetworkManager (`nmcli`)
- `sudo` (to restart NetworkManager)

## Usage
```bash
chmod +x wifi-fix.sh
./wifi-fix.sh
```

To connect to a network afterwards:
```bash
nmcli device wifi connect "NETWORK_NAME" password "PASSWORD"
```

## License
MIT
