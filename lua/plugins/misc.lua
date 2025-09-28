return { -- misc
    { 'kevinhwang91/nvim-bqf', ft = { 'qf' } },
    { 'numToStr/Comment.nvim', opts = {} },
    {
        'kylechui/nvim-surround',
        version = '*',
        event = 'VeryLazy',
        opts = {}
    },
    { 'tpope/vim-repeat' },
    { 'mbbill/undotree',        cmd = 'UndotreeToggle' },
    { 'godlygeek/tabular' },
    { 'sindrets/diffview.nvim', cmd = 'DiffviewOpen' },
    { "preservim/tagbar" },
    { "ARM9/arm-syntax-vim" },
    {
        "stevearc/conform.nvim",
        keys = {
            { "<leader>f", function() require("conform").format({ async = true }) end, mode = "",          desc = "Format buffer", },
            { "<F3>",      function() require('conform').format({ async = true }) end, mode = { 'n', 'v' } },
        },
        opts = {
            formatters_by_ft = {
                lua        = { "stylua" },
                python     = { "isort", "black" },
                javascript = { "prettierd", "prettier", stop_after_first = true },
                sh         = { "shfmt", },
                markdown   = { "prettierd", },
            },
            default_format_opts = {
                lsp_format = "fallback",
            },
        },
        init = function()
            vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
        end,
    },
    { -- 'rmagatti/auto-session',
        'rmagatti/auto-session',
        lazy = false,
        ---enables autocomplete for opts
        ---@module "auto-session"
        ---@type AutoSession.Config
        opts = {
            suppressed_dirs = {
                '~/',
                '~/Projects',
                '~/Downloads',
                '/',
                '/tmp/*'
            },
            bypass_save_filetypes = {
                "dashboard",
                "alpha",
                "neo-tree",
                "NvimTree",
                "lazy",
                "mason",
                "startify",
                "checkhealth",
                "qf",
            },
            auto_restore = false,
            auto_restore_last_session = false,
            cwd_change_handling = false,
        }
    },
}
