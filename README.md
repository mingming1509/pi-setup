# pi-setup

One script to install [Pi](https://pi.dev) on a fresh server with all the extensions and skills I use.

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
3. Install skills into `~/.pi/agent/skills/`:
   - `grill-with-docs`, `grilling`, `domain-modeling` (from [mattpocock/skills](https://github.com/mattpocock/skills), adapted for Pi — companion SKILL.md files are loaded with the Pi read tool)
   - `frontend-design`

## What is NOT included

Machine-specific configuration stays out of this repo on purpose:

- `~/.pi/agent/settings.json` — default model/provider, theme, thinking levels
- `~/.pi/agent/auth.json` — API keys and provider credentials
- `~/.pi/agent/omniroute.json` — omniroute provider config

After running `install.sh`, configure your provider auth before starting a session.

## Updating

- Extensions: `pi update --extensions`
- Pi itself: `pi update`
- Skills: edit the copies under `skills/` in this repo, commit, and re-run `./install.sh` on target machines (skills are replaced wholesale).

## Requirements

- Linux or macOS with `curl` and `bash`
- Node.js 22.19+ (the Pi installer can install it if missing)
