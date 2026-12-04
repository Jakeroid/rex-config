-- Neovim-aware copy/paste: inside (n)vim, Cmd+C / Cmd+V send <leader>y / <leader>p;
-- everywhere else they copy / paste as usual.

local TERMINAL = "com.superlogical.terminal"

-- Neovim leader key (see ~/.config/nvim/lua/config/leader.lua).
local VIM_LEADER_KEY = "space"

local function is_vim_focused(ctx)
    if not ctx.block_id then
        return false
    end

    local proc = rex.block.call(TERMINAL, "process", { block_id = ctx.block_id })
    if not proc or not proc.foreground then
        return false
    end

    local name = proc.foreground.name or ""
    return name:match("vim") ~= nil
end

local function send_leader(key)
    rex.client.queue("pane.send_key", { key = VIM_LEADER_KEY })
    rex.client.queue("pane.send_key", { key = key })
end

rex.action{
    name  = "copy_or_send_leader_y",
    title = "Copy (or <leader>y in Neovim)",
    run   = function(ctx, args)
        if is_vim_focused(ctx) then
            send_leader("y")
            return
        end
        rex.client.queue("pane.copy")
    end,
}

rex.action{
    name  = "paste_or_send_leader_p",
    title = "Paste (or <leader>p in Neovim)",
    run   = function(ctx, args)
        if is_vim_focused(ctx) then
            send_leader("p")
            return
        end
        rex.client.queue("pane.paste")
    end,
}
