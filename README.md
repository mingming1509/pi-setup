# pi-setup

One script to install [Pi](https://pi.dev) on a fresh server with all the extensions I use.

## Usage

```bash
git clone https://github.com/mingming1509/pi-setup.git
cd pi-setup
./install.sh
```

The script will:

1. Install Pi via the official installer (`curl -fsSL https://pi.dev/install.sh | sh`), skipped if `pi` is already on PATH.
2. Install npm packages (extensions):
   - `pi-subagents`
   - `pi-effort`
   - `pi-memory`
   - `pi-provider-omniroute`

## What is NOT included

Machine-specific configuration stays out of this repo on purpose:

- `~/.pi/agent/settings.json` — default model/provider, theme, thinking levels
- `~/.pi/agent/auth.json` — API keys and provider credentials
- `~/.pi/agent/omniroute.json` — omniroute provider config
- `~/.pi/agent/skills/` — skills

After running `install.sh`, configure your provider auth before starting a session.

## Updating

- Extensions: `pi update --extensions`
- Pi itself: `pi update`

## Requirements

- Linux or macOS with `curl` and `bash`
- Node.js 22.19+ (the Pi installer can install it if missing)
