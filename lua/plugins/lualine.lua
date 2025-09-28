local ai_provider = vim.g.ai_provider or "copilot" --  or "neocodeium"


local function get_dependencies()
    if ai_provider == "copilot" then
        return {
            'nvim-tree/nvim-web-devicons',
            'SmiteshP/nvim-navic',
            {
                'AndreM222/copilot-lualine',
                dependencies = {
                    "zbirenbaum/copilot.lua",
                }
            },
        }
    else
        return {
            'nvim-tree/nvim-web-devicons',
            'SmiteshP/nvim-navic',
            "monkoose/neocodeium",
        }
    end
end

local function neocodeium_status()
    local status, server_status = require("neocodeium").get_status()
    local symbols = {
        status = {
            [0] = "󰚩 ", -- Enabled
            [1] = "󱚧 ", -- Disabled Globally
            [2] = "󱙻 ", -- Disabled for Buffer
            [3] = "󱙺 ", -- Disabled for Buffer filetype
            [4] = "󱙺 ", -- Disabled for Buffer with enabled function
            [5] = "󱚠 ", -- Disabled for Buffer encoding
            [6] = "󱚠 ", -- Buffer is special type
        },
        server_status = {
            [0] = "󰣺 ", -- Connected
            [1] = "󰣻 ", -- Connecting
            [2] = "󰣽 ", -- Disconnected
        },
    }
    return symbols.status[status] .. symbols.server_status[server_status]
end

local ai_status = ai_provider == "copilot" and { "copilot", show_colors = true } or neocodeium_status

return { -- status line
    'nvim-lualine/lualine.nvim',
    dependencies = get_dependencies(),
    event = "VeryLazy",
    opts = {
        options = {
            globalstatus = true,
        },
        sections = {
            lualine_a = { 'mode' },
            lualine_b = { 'branch', 'diff', 'diagnostics' },
            lualine_c = {
                'filename',
                { "navic", color_correction = "dynamic" },
            },
            lualine_x = {
                'encoding', 'fileformat', 'filetype',
                ai_status,
            },
            lualine_y = { 'progress' },
            lualine_z = { 'location' }
        },

        extensions = {
            "neo-tree",
            "lazy",
            "fugitive",
            "fzf",
            "man",
            "nvim-tree",
            "quickfix",
        }
    }
}

