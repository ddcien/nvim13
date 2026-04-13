-- bootstrap lazy.nvim, LazyVim and your plugins
if vim.g.vscode then return end

-- require('vim._core.ui2').enable({})
-- require('vim._core.ui2').enable()


require("config.options")

if vim.g.started_by_firenvim == true then
    vim.o.laststatus = 0
end

require("config.lazy")
vim.cmd [[colorscheme tokyonight]]
require("config.keymaps")
require("config.autocmds")
