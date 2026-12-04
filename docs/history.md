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
