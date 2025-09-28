return { -- markdown
    {
        'iamcco/markdown-preview.nvim',
        cmd = { 'MarkdownPreview' },
        ft = { "markdown", "codecompanion" },
        build = function() vim.fn['mkdp#util#install']() end,
        init = function()
            vim.g.mkdp_filetypes = { 'markdown' }
            vim.g.mkdp_preview_options = {
                disable_filename = true
            }
        end,
    },
    -- {
    --     "OXY2DEV/markview.nvim",
    --     lazy = false,
    -- },
    {
        'MeanderingProgrammer/render-markdown.nvim',
        dependencies = {
            'nvim-treesitter/nvim-treesitter',
            'nvim-tree/nvim-web-devicons'
        },
        opts = {},
        ft = { 'markdown', }
    },
}
