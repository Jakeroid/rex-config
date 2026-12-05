# History

Append-only. One entry per task or session. Newest at the bottom.

Template:

```md
## YYYY-MM-DD · Title
- Did:
- Decisions: D-XXX (or none)
- Next:
```

---

## 2026-12-04 · Project setup
- Did: created AGENTS.md, CLAUDE.md, docs/decisions.md, docs/history.md
- Decisions: D-001
- Next: define first workflow

## 2026-12-04 · Git setup
- Did: initialized git repo (branch `main`), added remote `origin` (https://github.com/Jakeroid/rex-config), added `.gitignore` (`.DS_Store`), made initial commit
- Decisions: none
- Next: define first workflow

## 2026-12-04 · Switch repo to SHA-256 and push
- Did: first push failed due to hash format mismatch; renamed old repo to `.git-sha1-backup/` (excluded locally), re-initialized as SHA-256, replayed both commits, pushed `main` to `origin`
- Decisions: D-002
- Next: decide whether to delete `.git-sha1-backup/`; define first workflow

## 2026-12-04 · Record project purpose
- Did: added `README.md` with the project purpose (Rex config based on https://github.com/Jakeroid/wezterm-config); added a Purpose section to `AGENTS.md`
- Decisions: none
- Next: review the WezTerm config and map its settings to Rex

## 2026-12-04 · Map WezTerm config to Rex and draft init.lua
- Did: compared https://github.com/Jakeroid/wezterm-config with the Rex docs and wrote `docs/wezterm-to-rex.md`; drafted `init.lua`, `keybindings.lua`, `nvim_integration.lua` (Neovim-aware Cmd+C/Cmd+V, Cmd+N named session, Cmd+Shift+F Go to Anything); `rex config check ./init.lua` passes (4 bindings, 3 actions, no errors). Not installed to `~/.config/rex` and not tried live
- Decisions: D-003
- Next: install to `~/.config/rex`, `rex config reload`, test the bindings; set appearance in Rex Settings

## 2026-12-04 · Config review and task folder
- Did: ran a read-only review of the Rex config (no confirmed bugs; main gap: Cmd+N duplicates an existing session name instead of switching to it); created `docs/tasks/` with `001-update-stale-logs.md` and `002-exact-nvim-detection.md` from review items 3 and 4
- Decisions: D-004
- Next: work through `docs/tasks/`; decide on other review items (Cmd+N switch-if-exists, mapping doc gaps, silent prompt failure)

## 2026-12-04 · Switch Cmd+N to Rex default
- Did: removed the `new_named_session` action and its `cmd+n` binding from `keybindings.lua`; noted Cmd+N under Rex defaults; updated the Cmd+N row in `docs/wezterm-to-rex.md`
- Decisions: D-005
- Next: reload and try Cmd+N live; confirm in the Rex menu bar that New Session is on Cmd+N

## 2026-12-04 · Point AGENTS.md to docs/tasks/
- Did: added a Tasks section to `AGENTS.md` pointing to `docs/tasks/`; committed and pushed the review follow-ups, task files and Cmd+N change
- Decisions: D-004
- Next: try Cmd+N live; work through `docs/tasks/` (001, 002)

## 2026-12-05 · Unbind Cmd+Shift+F
- Did: removed the `shift+cmd+f` → `pane.go_to` binding from `keybindings.lua`; noted Cmd+P (Go to Anything) under Rex defaults; updated the Cmd+Shift+F row in `docs/wezterm-to-rex.md`
- Decisions: D-006
- Next: `rex config reload`, then try Cmd+P and confirm Cmd+Shift+F does nothing

## 2026-12-05 · Return config to Rex defaults
- Did: deleted `nvim_integration.lua`; removed its `require` from `init.lua` and the `cmd+c`/`cmd+v` bindings from `keybindings.lua` (now comments only); updated the Cmd+C/Cmd+V row in `docs/wezterm-to-rex.md`; put task 002 on hold
- Decisions: D-007
- Next: `rex config reload`; check that Cmd+C/Cmd+V copy/paste and that Cmd+V pastes in Neovim insert and normal mode; revisit keybindings later
