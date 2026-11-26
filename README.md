<p align="center"><img src="data/claude-usage-tray.png" width="96" alt=""></p>

# Claude Usage Tray

A tiny Linux tray indicator that shows how much of your **Claude subscription** you have used:
the 5-hour session limit, the 7-day limit and any per-model limit (for example Fable),
the same numbers `/usage` shows in Claude Code. The menu also lists today's token count
per model, summed from your local Claude Code transcripts.

> Unofficial community tool. Not affiliated with or endorsed by Anthropic.

## Display styles

Pick one in the tray menu → **Style**. The choice is saved in `~/.config/claude-usage-tray.json`.

| Style | What the panel shows |
|---|---|
| Separate | one bar per limit (`7d 24%`, `5h 11%`, `Fable 16%`) |
| Stacked bars | a single icon with one thin bar per limit |
| Concentric rings (default) | a single icon: outer = 7d, middle = 5h, inner = per-model |
| Worst value | only the highest limit, as a bar with its name and % |

Colours: green up to 70 %, amber up to 85 %, red above. The menu shows each limit with a
small ring, a text bar (`▰▰▱▱▱▱▱▱▱▱`), the % and when it resets.

## Language

The UI follows the system language (`LC_ALL`, `LC_MESSAGES` or `LANG`): Portuguese and English
for now, English otherwise. Weekday names follow the system locale. To add a language,
add an entry to `TEXTS` in `src/claude-usage-tray`.

## Install

Download from the [latest release](https://github.com/correaschneider/claude-usage-tray/releases/latest).

**Debian / Ubuntu**
```bash
sudo apt install ./claude-usage-tray_*_all.deb
```

**Fedora / openSUSE**
```bash
sudo dnf install ./claude-usage-tray-*.noarch.rpm
```

**Arch** — put the release's `PKGBUILD` in an empty folder and run `makepkg -si`.

**Any distro, per user (no root)**
```bash
tar xzf claude-usage-tray-*.tar.gz && ./claude-usage-tray-*/install.sh
```

It starts automatically on the next login. To start now: `claude-usage-tray &`.

### Requirements

- Python 3.10+, PyGObject, GTK 3 and Ayatana AppIndicator 3 (pulled in by the packages)
- **GNOME:** the *AppIndicator and KStatusNotifierItem Support* extension
  (`gnome-shell-extension-appindicator` on Ubuntu/Debian). KDE, XFCE, Cinnamon and MATE work out of the box.
- Claude Code logged in with a Claude subscription (it reads `~/.claude/.credentials.json`)

## How it works

- Every 3 minutes it calls `https://api.anthropic.com/api/oauth/usage` with the OAuth access
  token Claude Code already stored. This endpoint is **undocumented** and may change.
- Rate limits: at most one call per minute. On HTTP 429 it honours `Retry-After`, otherwise backs off
  5 → 10 → 20 → 30 min, keeps showing the last good values and greys out *Refresh now* with a countdown.
- It never refreshes or writes the token. If it shows `relogar`/401, log in to Claude Code again.
- Token counts come only from local files in `~/.claude/projects/**/*.jsonl`. Nothing else leaves your machine.
- Icons are generated as SVG in `~/.cache/claude-usage-tray/`.

```bash
claude-usage-tray --once      # print limits and today's tokens, no GUI
claude-usage-tray --version
```

## Build

```bash
scripts/build.sh   # dist/: .deb, .rpm (via the official fedora Docker image), .tar.gz, PKGBUILD, SHA256SUMS
```

Needs `dpkg-deb`, `fakeroot` and Docker.

## License

MIT
