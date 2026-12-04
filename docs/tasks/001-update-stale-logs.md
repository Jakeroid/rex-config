# 001 · Update stale logs after install

- Status: open
- Source: config review 2026-12-04, item 3
- Problem:
  - `docs/wezterm-to-rex.md` lines 13-15 still mark Cmd+C/Cmd+V, Cmd+N and Cmd+Shift+F as "Drafted, not tried live" / "Drafted".
  - `docs/history.md` last entry says "Not installed to `~/.config/rex` and not tried live". Since then `~/.config/rex` was symlinked to this repo, `rex config check` passes (4 bindings, 3 actions, no errors) and the user confirmed it works.
- Do:
  - Update the status column in `docs/wezterm-to-rex.md` to reflect the live install.
  - Append a history entry for the install (do not edit the old entry; logs are append-only).
- Done when: the mapping doc and history both reflect the live install.
