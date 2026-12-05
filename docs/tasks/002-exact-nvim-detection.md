# 002 · Exact Neovim process-name detection

- Status: on hold (`nvim_integration.lua` removed, see D-007)
- Source: config review 2026-12-04, item 4
- Problem: `nvim_integration.lua:19-20` uses `name:match("vim")`, a substring match. Any foreground program whose name contains "vim" is treated as Neovim, so Cmd+C / Cmd+V would send `<leader>y` / `<leader>p` to it instead of copying/pasting. Low risk, but loose.
- Do: match exact names instead, e.g.
  ```lua
  local VIM_NAMES = { nvim = true, vim = true, vi = true }
  return VIM_NAMES[proc.foreground.name or ""] == true
  ```
- Check:
  - `rex config check ./init.lua` passes.
  - Live: Cmd+C / Cmd+V in nvim, vim and vi send leader keys; in a plain shell they copy/paste.
  - Confirm the actual `proc.foreground.name` for `vi` and `vim` (reviewer inferred them, didn't observe them).
- Done when: exact-name match is in place and the live checks pass.
