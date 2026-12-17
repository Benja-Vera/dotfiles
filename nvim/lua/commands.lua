-- Latex template command
vim.api.nvim_create_user_command("Template", function(opts)
    local arg = vim.split(opts.args, " ")
    local out = vim.fn.system({
        "python3",
        vim.fn.stdpath("config") .. "/scripts/template.py",
        arg[1],
        arg[2],
    })

    print(out)
end, {
    nargs = "+",
    complete = function(arg_lead, cmd_line, cursor_pos)
        -- Split everything up to the cursor to figure out which argument we're on
        local args = vim.split(cmd_line:sub(1, cursor_pos), "%s+", { trimempty = false })

        -- 1st argument: list directories inside <config>/templates
        if #args == 2 then
            local templates_dir = vim.fn.stdpath("config") .. "/templates"
            local templates = {}

            for name, type in vim.fs.dir(templates_dir) do
                if type == "directory" and vim.startswith(name, arg_lead) then
                    table.insert(templates, name)
                end
            end

            return templates
        end

        -- 2nd argument: fall back to standard directory completion
        if #args == 3 then
            return vim.fn.getcompletion(arg_lead, "dir")
        end

        return {}
    end,
})

-- Command for making the bg transparent
local function set_transparent_bg()
    local groups = { "Normal", "NormalNC", "NonText", "SignColumn", "EndOfBuffer" }
    for _, group in ipairs(groups) do
        vim.api.nvim_set_hl(0, group, { bg = "NONE", ctermbg = "NONE" })
    end
end

vim.api.nvim_create_user_command("Transparent", set_transparent_bg, { desc = "Make background transparent" })
