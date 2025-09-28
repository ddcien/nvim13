local ai_provider = vim.g.ai_provider or "copilot" --  or "neocodeium"


return {
    {
        "CopilotC-Nvim/CopilotChat.nvim",
        dependencies = {
            { "nvim-lua/plenary.nvim", branch = "master" },
        },
        build = "make tiktoken",
        opts = {
            -- See Configuration section for options
        },
    },
    {
        "zbirenbaum/copilot.lua",
        build = ":Copilot auth",
        cond = ai_provider == "copilot",
        optional = true,
        event = "VeryLazy",
        opts = {
            panel = { enabled = false, },
            suggestion = {
                enabled = true,
                auto_trigger = true,
                hide_during_completion = false,
                keymap = {
                    accept = "<A-f>",
                    next = "<A-e>",
                    accept_word = "<A-w>",
                    accept_line = "<A-a>",
                    prev = "<A-r>",
                    dismiss = "<A-c>",
                },
            },
        },
    },
    {
        "monkoose/neocodeium",
        event = "VeryLazy",
        cond = ai_provider == "neocodeium",
        optional = true,
        opts = {
            filetypes = {
                TelescopePrompt = false,
                ["dap-repl"] = false,
            },
        },
        config = function(_, opts)
            local neocodeium = require("neocodeium")
            vim.keymap.set("i", "<A-f>", neocodeium.accept)
            vim.keymap.set("i", "<A-w>", neocodeium.accept_word)
            vim.keymap.set("i", "<A-a>", neocodeium.accept_line)
            vim.keymap.set("i", "<A-e>", neocodeium.cycle_or_complete)
            vim.keymap.set("i", "<A-r>", function() neocodeium.cycle_or_complete(-1) end)
            vim.keymap.set("i", "<A-c>", neocodeium.clear)
            neocodeium.setup(opts)
        end
    }
}

