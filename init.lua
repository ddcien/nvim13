-- bootstrap lazy.nvim, LazyVim and your plugins
if vim.g.vscode then return end

require("config.options")
require("config.lazy")
vim.cmd [[colorscheme tokyonight]]
require("config.keymaps")
require("config.autocmds")
