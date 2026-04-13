return { -- "saghen/blink.cmp",
    "saghen/blink.cmp",
    version = '1.*',
    event = "InsertEnter",
    dependencies = {
        "rafamadriz/friendly-snippets",
        "folke/lazydev.nvim"
    },
    -- TODO(CIEN): WTF!!
    opts_extend = {
        "sources.completion.enabled_providers",
        "sources.default",
    },

    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
        -- TODO(CIEN): fix snippets
        -- snippets = {},
        appearance = {
            use_nvim_cmp_as_default = false,
            nerd_font_variant = "mono",
            kind_icons = require("config.icons").kind
        },
        completion = {
            list = {
                selection = { preselect = false },
            },
            accept = {
                -- experimental auto-brackets support
                auto_brackets = {
                    enabled = true,
                },
            },
            menu = {
                draw = {
                    components = {
                        source_name = {
                            width = { max = 30 },
                            text = function(ctx)
                                if (ctx.item.client_id) then
                                    return "LSP: " .. assert(vim.lsp.get_client_by_id(ctx.item.client_id)).name
                                end
                                return ctx.source_name
                            end,
                            highlight = 'BlinkCmpSource',
                        },
                    },
                    columns = {
                        { 'kind_icon' },
                        { 'label',      'label_description', gap = 1 },
                        { "source_name" }
                    },
                    treesitter = { "lsp" },
                },
            },
            documentation = {
                auto_show = true,
            },
            ghost_text = {
                enabled = false,
            },
        },
        signature = {
            enabled = true,
            window = {
                border = 'rounded',
            },
        },
        sources = {
            default = { "lsp", "path", "snippets", "buffer" },
            per_filetype = {
                lua = { inherit_defaults = true, 'lazydev' },
            },
            providers = {
                lazydev = {
                    name = "LazyDev",
                    module = "lazydev.integrations.blink",
                    score_offset = 100,
                },
            },
        },

        cmdline = {
            enabled = false,
        },

        keymap = {
            preset = "enter",
            ["<C-y>"] = { "select_and_accept" },
        },
    },
}
