# claude-usage-tray

Single-file Python/GTK3 tray indicator (`src/claude-usage-tray`) showing Claude subscription limits.

## Layout
- `src/claude-usage-tray` — the whole app. `__version__` here is the single source of the version.
- `data/` — icon (SVG is the source, PNG is rendered from it) and the `.desktop` file (also used for autostart).
- `packaging/{deb,rpm,arch}` — templates; `@VERSION@`/`@SHA256@` are filled by `scripts/build.sh`.
- `scripts/build.sh` → `dist/`; `scripts/install.sh` — per-user install shipped inside the tarball.

## Rules
- Read-only towards the user's Claude account: never refresh, write or log the OAuth token.
- The usage endpoint is undocumented; handle missing fields and HTTP errors without crashing.
- The tray menu is exported over D-Bus (dbusmenu): only text and small square icons render.
  Custom widgets or wide images do not show up (GNOME scales menu images to ~16 px).
- Different icon sizes in the same indicator leave ghosts on GNOME: each unified style uses its own indicator.
- Icon file names must change with the value: indicators cache icons by name.
- Test without GUI with `--once`; run `python3 -m py_compile src/claude-usage-tray` before committing.

- User-facing strings go through `_()` with keys in `TEXTS` (en + pt); English is the fallback.

- Every API call goes through `fetch_limits()` (rate limit window in `_rl`); never call `_fetch_limits()` directly.

## Release
1. Bump `__version__`, commit, tag `vX.Y.Z`.
2. `scripts/build.sh`
3. `gh release create vX.Y.Z dist/*`
