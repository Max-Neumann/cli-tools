# Personal CLI Tools

A collection of custom, modular Bash utilities for my Linux workflow.

## Tools Included

### `adate` (v1.0.0)
Automatically prepends ISO 8601 timestamps (`YYYY-MM-DD_`) to filenames based on the earliest available file timestamp (modification vs. creation date), sanitizes spaces, and supports whitelisting via XDG config files (`~/.config/adate/`).

* **Scan directory:** `adate -r --scan .`
* **Rename & fix spaces:** `adate -rs .`
* **Edit whitelist / config:** `adate --whitelist` / `adate --config`
* **Read manual:** `man adate`

## Installation

### Universal (Any Linux Distro)
```bash
git clone git@github.com:YOUR-USERNAME/YOUR-REPO.git
cd YOUR-REPO
chmod +x install.sh
./install.sh
```

### Arch Linux (`pacman` package)
```bash
cd YOUR-REPO/adate
makepkg -si
```
