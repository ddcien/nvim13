return
{
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        ---@module "ibl"
        ---@type ibl.config
        opts = {},
    },

    { -- 'nvim-tree/nvim-tree.lua',
        'nvim-tree/nvim-tree.lua',
        config = function()
            require('nvim-tree').setup({
                on_attach = function(bufnr)
                    require('nvim-tree.api').config.mappings.default_on_attach(bufnr)
                    vim.keymap.del('n', '<c-e>', { buffer = bufnr })
                end
            })
            vim.keymap.set('n', '<c-e>', '<cmd>NvimTreeToggle<cr>', { noremap = true, silent = true })
        end
    },


    {
        "folke/snacks.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            dashboard = { enabled = false, },
            indent = { enabled = false },
            -- explorer = { enabled = false },
            scroll = { enabled = false },
            statuscolumn = { enabled = false },

            input = { enabled = true },
            notifier = { enabled = true },
            scope = { enabled = true },
            toggle = { enabled = true },
            quickfile = { enabled = true },
            words = { enabled = false },
            bigfile = { enabled = true },
            picker = { enabled = true, },
        },
        keys = {
            { "<c-p>", function() require("snacks").picker.files() end,  desc = "Find Files" },
        },
    }
}
