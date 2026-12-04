-- Key bindings. A WezTerm "workspace" maps to a Rex session.
--
-- Already Rex defaults, so not bound here:
--   Cmd+W        close pane (client.close)
--   Cmd+Shift+N  new window (client.window.new)
--   Cmd+N        new session (session.new); kept instead of WezTerm's named workspace, see D-005

-- Neovim-aware copy/paste (see nvim_integration.lua).
rex.bind("cmd+c", "copy_or_send_leader_y")
rex.bind("cmd+v", "paste_or_send_leader_p")

-- Fuzzy switcher over sessions, tabs and panes (WezTerm: workspaces manager).
rex.bind("shift+cmd+f", "pane.go_to")
