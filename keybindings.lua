-- Key bindings. A WezTerm "workspace" maps to a Rex session.
--
-- Already Rex defaults, so not bound here:
--   Cmd+W        close pane (client.close)
--   Cmd+Shift+N  new window (client.window.new)

-- Prompt for a name, create a session with that name, and switch to it.
rex.action{
    name  = "new_named_session",
    title = "New Named Session…",
    run   = function(ctx, args)
        local name = rex.ui.input{ title = "Enter name for new workspace" }
        if not name or name == "" then
            return
        end

        local result, err = rex.call("session.create", {
            label = name,
            initial_windows = {
                { layout = rex.layout.block{ flavor = "com.superlogical.terminal.shell" } },
            },
        })
        if err ~= nil then
            error(err, 0)
        end

        rex.client.queue("session.select", { session_id = result.session_id })
    end,
}

-- Neovim-aware copy/paste (see nvim_integration.lua).
rex.bind("cmd+c", "copy_or_send_leader_y")
rex.bind("cmd+v", "paste_or_send_leader_p")

-- New named session (WezTerm: new named workspace).
rex.bind("cmd+n", "new_named_session")

-- Fuzzy switcher over sessions, tabs and panes (WezTerm: workspaces manager).
rex.bind("shift+cmd+f", "pane.go_to")
