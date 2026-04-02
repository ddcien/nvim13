return {
    -- { 'windwp/nvim-autopairs', event = 'InsertEnter', opts = {}, },
    {
        'saghen/blink.pairs',
        version = '*', -- (recommended) only required with prebuilt binaries
        -- download prebuilt binaries from github releases
        dependencies = 'saghen/blink.download',
        --- @module 'blink.pairs'
        --- @type blink.pairs.Config
        opts = {}
    },
    {
        "folke/ts-comments.nvim",
        event = "VeryLazy",
        opts = {},
    },
    {
        "folke/todo-comments.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        cmd = {
            'TodoLocList',
            'TodoQuickFix',
        },
        opts = {}
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        opts = {},
    },
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            },
        },
    },
}
