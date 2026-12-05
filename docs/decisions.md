# Decisions

Append-only. Newest at the bottom. To change a decision, add a new entry with `Supersedes D-XXX`.

Template:

```md
## D-XXX · YYYY-MM-DD · Title
- Context:
- Decision:
- Alternatives:
- Status: accepted | superseded by D-XXX
```

---

## D-001 · 2026-12-04 · Use plain Markdown logs
- Context: need lightweight memory for an AI workflow
- Decision: two append-only Markdown files, `docs/decisions.md` and `docs/history.md`, with rules in `AGENTS.md`
- Alternatives: ADR folder (one file per decision), JSON logs
- Status: accepted

## D-002 · 2026-12-04 · Use SHA-256 git object format
- Context: GitHub remote `Jakeroid/rex-config` uses SHA-256; push from the local SHA-1 repo failed ("receiving end does not support this repository's hash algorithm")
- Decision: recreate the local repo with `--object-format=sha256` and replay the existing commits (same messages, dates and content)
- Alternatives: recreate the GitHub repo as SHA-1 (keeps wider tool compatibility, but means deleting the remote repo)
- Status: accepted

## D-003 · 2026-12-04 · Repo layout mirrors ~/.config/rex
- Context: need a place for the Rex config; the WezTerm repo is cloned straight into `~/.config/wezterm`
- Decision: repo root holds the Rex config files (`init.lua`, `keybindings.lua`, `nvim_integration.lua`), so it can be cloned or symlinked as `~/.config/rex`; split files mirror the WezTerm repo
- Alternatives: single `init.lua`; config in a subfolder (e.g. `rex/`)
- Status: accepted

## D-004 · 2026-12-04 · AI task files in docs/tasks/
- Context: the config review produced follow-up items; want them tracked as separate tasks for AI sessions
- Decision: one Markdown file per task in `docs/tasks/`, named `NNN-short-slug.md`, with Status, Source, Problem, Do and Done-when fields
- Alternatives: `tasks/ai/` or `ai-tasks/` at repo root; a single TODO list file
- Status: accepted

## D-005 · 2026-12-04 · Use Rex default Cmd+N instead of named-session prompt
- Context: the custom `new_named_session` action (Cmd+N) mimicked WezTerm's named workspace but always created a session, even when one with that name existed (review item 1). Rex already has New Session, Rename Session and Go to Anything
- Decision: remove the custom Cmd+N binding and action; use Rex's default New Session (`session.new`); rename and switch with Rex's built-in actions. Trial; revisit if it doesn't fit
- Alternatives: prompt for a name and switch if it exists (WezTerm parity, ~8 more lines); keep the current prompt (creates duplicates)
- Status: accepted

## D-006 · 2026-12-05 · Unbind Cmd+Shift+F, use Rex default Cmd+P for Go to Anything
- Context: `shift+cmd+f` was bound to `pane.go_to` to match WezTerm's workspaces manager; Rex already ships Go to Anything on Cmd+P, and Shift+Cmd+F has no Rex default (per the docs' Mac Actions table)
- Decision: remove the `shift+cmd+f` binding; use Rex's default Cmd+P for Go to Anything
- Alternatives: keep the WezTerm-style Cmd+Shift+F binding
- Status: accepted

## D-007 · 2026-12-05 · Remove Neovim-aware Cmd+C/Cmd+V, use Rex defaults
- Context: Cmd+V sent `<leader>p` to Neovim, which types ` p` in insert mode, the `:` command line, picker prompts and `:terminal` (`<leader>p` is only mapped in normal/visual). A plain terminal paste works in every Neovim mode. With Cmd+V plain, only the Cmd+C → `<leader>y` shortcut was left
- Decision: return to Rex defaults for now: delete `nvim_integration.lua`, its `require` in `init.lua`, and the `cmd+c`/`cmd+v` bindings. In Neovim, copy to the system clipboard with `<leader>y`; paste with Cmd+V or `<leader>p`. Revisit keybindings later
- Alternatives: keep Neovim-aware Cmd+C and make Cmd+V a plain paste; keep both as is; set `clipboard=unnamedplus` in Neovim
- Status: accepted
