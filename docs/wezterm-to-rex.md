# WezTerm → Rex mapping

Source: https://github.com/Jakeroid/wezterm-config (plus local `~/.config/wezterm/local_settings.lua`).
Checked against Rex 1.0.x docs (https://www.superlogical.com/rex/docs) on 2026-12-04.

Key fact: Rex's `init.lua` only covers key bindings, custom actions and resume rules.
Appearance is set in the Rex app's Settings, not in a file.

## In `init.lua`

| WezTerm | Rex | Status |
|---|---|---|
| Cmd+C / Cmd+V: `<leader>y` / `<leader>p` in (n)vim, else copy/paste | Rex default copy/paste; Neovim-aware actions removed for now, see D-007. In Neovim use `<leader>y` to copy to the system clipboard, Cmd+V or `<leader>p` to paste | Default, not bound |
| Cmd+N: prompt for name, new workspace (or switch to it if it exists) | Rex default `session.new` (unnamed session, auto label); rename with `session.rename`, switch with Go to Anything. Custom action removed, see D-005 | Default, not bound |
| Cmd+Shift+F: fuzzy workspaces + tabs | Rex default `pane.go_to` (Go to Anything) on Cmd+P; Cmd+Shift+F left unbound, see D-006 | Default, not bound |
| Cmd+W: close pane (with confirm) | Rex default `client.close`; no confirm, but Cmd+Shift+T reopens | Default, not bound |
| Cmd+Shift+N: new window | Rex default `client.window.new` | Default, not bound |
| `local_settings.lua` overrides | Not ported; would only cover `init.lua` features | Skipped |

## In Rex Settings (manual)

| WezTerm | Rex Settings |
|---|---|
| Font `Lilex Nerd Font Mono`, 14 | Terminal › Typography |
| Color scheme `MaterialOcean` | Themes › Dark theme (Import Theme if not built in; unverified) |
| Cursor `BlinkingBar`, 500 ms | Terminal › Cursor: Bar; Blink speed Custom, 500 ms. No thickness setting |
| Padding 0 (local: top 20) | Interface › Padding X / Padding Y (no separate top) |
| Tab bar at bottom | Interface › Toolbar layout: Below |

## No Rex equivalent

- Custom tab titles (`N:title` with custom colors). Cmd+1…9 tab switching is built in.
- Workspace name in the right status bar (Rex shows sessions in the sidebar).
- Fullscreen on launch (`init.lua` has no startup hook); use Ctrl+Cmd+F.
- Tab bar styling (plain tab bar, max width, colors, hidden new-tab button), scroll bar off.
