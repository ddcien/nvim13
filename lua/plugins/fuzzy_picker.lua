local fuzzy_picker = vim.g.fuzzy_picker or "telescope"

return {
    { -- telescope
        'nvim-telescope/telescope.nvim',
        tag = 'v0.2.0',
        cond = fuzzy_picker == 'telescope',
        -- branch = '0.1.x',
        event = 'VimEnter',
        dependencies = {
            'nvim-lua/plenary.nvim',
            {
                'nvim-telescope/telescope-fzf-native.nvim',
                build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release'
            },
            -- 'nvim-treesitter/nvim-treesitter',
            'nvim-tree/nvim-web-devicons',
            'nvim-telescope/telescope-ui-select.nvim',
            'nvim-telescope/telescope-file-browser.nvim',
        },
        config = function()
            local telescope = require('telescope')
            local actions = require('telescope.actions')

            telescope.load_extension('fzf')
            telescope.load_extension('ui-select')
            telescope.load_extension('file_browser')

            require('telescope').setup {
                defaults = {
                    layout_strategy = 'horizontal',
                    layout_config = {
                        vertical = { width = 0.8 }
                        -- other layout configuration here
                    },
                    dynamic_preview_title = true,
                    mappings = {
                        i = {
                            ['<C-j>'] = actions.move_selection_next,
                            ['<C-k>'] = actions.move_selection_previous,
                        },
                    },
                },
                extensions = {
                    ['fzf'] = {
                        fuzzy = true,
                        override_generic_sorter = true,
                        override_file_sorter = true,
                        case_mode = 'smart_case',
                    },
                    ['ui-select'] = {
                        require('telescope.themes').get_dropdown(),
                    },
                },
            }
            vim.api.nvim_create_autocmd('User', {
                pattern = 'TelescopePreviewerLoaded',
                callback = function()
                    vim.wo.number = true
                end,
            })
        end,
    },

    {
        -- "folke/snacks.nvim",
        lazy = false,
        priority = 1000,
        dev = true,
        dir = "~/work/snacks.nvim",

        opts = {
            styles = {
                notification = {
                    focusable = false,
                }
            },
            animate = { enabled = false },      -- Efficient animations including over 45 easing functions (library) 	
            bigfile = { enabled = true },       -- Deal with big files 	‼️
            bufdelete = { enabled = true },     -- Delete buffers without disrupting window layout 	
            dashboard = { enabled = false },    -- Beautiful declarative dashboards 	‼️
            debug = { enabled = true },         -- Pretty inspect & backtraces for debugging 	
            dim = { enabled = true },           -- Focus on the active scope by dimming the rest 	
            explorer = { enabled = false },     -- A file explorer (picker in disguise) 	‼️
            gh = { enabled = false },           -- GitHub CLI integration 	
            git = { enabled = true },           -- Git utilities 	
            gitbrowse = { enabled = false },    -- Open the current file, branch, commit, or repo in a browser (e.g. GitHub, GitLab, Bitbucket) 	
            image = { enabled = true },         -- Image viewer using Kitty Graphics Protocol, supported by kitty, wezterm and ghostty 	‼️
            indent = { enabled = false },       -- Indent guides and scopes 	
            input = { enabled = true },         -- Better vim.ui.input 	‼️
            keymap = { enabled = true },        -- Better vim.keymap with support for filetypes and LSP clients 	
            layout = { enabled = true },        -- Window layouts 	
            lazygit = { enabled = true },       -- Open LazyGit in a float, auto-configure colorscheme and integration with Neovim 	
            notifier = { enabled = false },      -- Pretty vim.notify 	‼️
            notify = { enabled = false },        -- Utility functions to work with Neovim's vim.notify 	
            picker = { enabled = true },        -- Picker for selecting items 	‼️
            profiler = { enabled = true },      -- Neovim lua profiler 	
            quickfile = { enabled = true },     -- When doing nvim somefile.txt, it will render the file as quickly as possible, before loading your plugins. 	‼️
            rename = { enabled = true },        -- LSP-integrated file renaming with support for plugins like neo-tree.nvim and mini.files. 	
            scope = { enabled = false },        -- Scope detection, text objects and jumping based on treesitter or indent 	‼️
            scratch = { enabled = true },       -- Scratch buffers with a persistent file 	
            scroll = { enabled = false },       -- Smooth scrolling 	‼️
            statuscolumn = { enabled = false }, -- Pretty status column 	‼️
            terminal = { enabled = true },      -- Create and toggle floating/split terminals 	
            toggle = { enabled = true },        -- Toggle keymaps integrated with which-key icons / colors 	
            util = { enabled = true },          -- Utility functions for Snacks (library) 	
            win = { enabled = true },           -- Create and manage floating windows or splits 	
            words = { enabled = false },        -- Auto-show LSP references and quickly navigate between them 	‼️
            zen = { enabled = false },          -- Zen mode • distraction-free coding 	
            --
            --
            --
            --
            -- bigfile = { enabled = true },       -- Deal with big files
            -- dashboard = { enabled = false, },   -- goolord/alpha-nvim
            -- explorer = { enabled = false },     -- nvim-tree/nvim-tree.lua
            -- image = { enabled = true },         -- Image viewer using Kitty Graphics Protocol
            --
            -- indent = { enabled = false },       -- lukas-reineke/indent-blankline.nvim
            -- scroll = { enabled = false },       -- ???
            -- statuscolumn = { enabled = false }, -- ??
            --
            -- input = { enabled = true },
            -- notifier = { enabled = true },
            -- scope = { enabled = true },
            -- toggle = { enabled = true },
            -- quickfile = { enabled = true },
            -- words = { enabled = false },
            -- picker = { enabled = true },
            -- snippet = { enabled = true },
        },
    }
}
