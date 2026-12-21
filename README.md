# Argos Scripts for GNOME Top Panel

My personal collection of [Argos](https://github.com/p-e-w/argos) plugins — Bash scripts that bring system info, app integrations, and custom utilities to the GNOME top bar.

## Overview

[Argos](https://github.com/p-e-w/argos) turns any executable's stdout into a dropdown panel menu in GNOME Shell. This repo collects ready-to-use plugins so you can add functionality to your top bar without writing code from scratch.

Each script is self-contained, well-documented, and follows Argos's output format. Drop a script into `~/.config/argos`, make it executable, and it appears in your panel instantly.

## Scripts

| Script | Description |
| ------ | ----------- |
| [**LXC Containers**](./lxc.5s+.sh) | Displays the number of running LXC containers in the top bar. Expands to show each container's status (running/stopped) with one-click actions to start, stop, restart, or open a shell — all without leaving the panel. |
| [**Web Bookmarks**](./web-bookmarks.sh) | A customizable quick-launch panel for your most-used internal web apps. Edit the `BOOKMARKS` array to add or remove shortcuts to any URL. |

## Installation

### Quick start

1. Clone this repository (or download individual scripts):

   ```bash
   git clone https://github.com/major-cowboy/Argos-Scripts.git
   ```

2. Copy any script into the Argos plugin directory:

   ```bash
   mkdir -p ~/.config/argos
   cp Argos-Scripts/lxc.5s+.sh ~/.config/argos/
   ```

3. Make the script executable:

   ```bash
   chmod +x ~/.config/argos/lxc.5s+.sh
   ```

4. Configure any required dependencies (see each script for details).

5. The Argos extension will automatically detect and run the script. If Argos is already running, click the script's panel button to trigger a refresh.

### Filename convention

Scripts in this repo follow Argos's filename convention:

```
NAME.INTERVAL.EXTENSION
```

For example, `lxc.5s+.sh` runs every **5 seconds** and also re-runs when the dropdown is opened (the `+` suffix). Replace the interval with:

- `5s` — every 5 seconds
- `1m` — every minute
- `30m` — every 30 minutes
- `+` suffix — also re-run when the dropdown is opened (e.g. `5m+.sh`)

## Contributing

Scripts and ideas are welcome. If you've built an Argos plugin you think others would find useful, feel free to open a pull request. For guidance on the Argos output format, see the upstream [Argos documentation](https://github.com/p-e-w/argos#output-format).

## Credits

- [Argos](https://github.com/p-e-w/argos) by Philipp Emanuel Weidmann — the GNOME Shell extension this repo is built for
- [BitBar](https://github.com/matryer/bitbar) — the original menu-bar script runner that inspired Argos
