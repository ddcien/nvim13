-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.options")
require("config.lazy")
vim.cmd [[colorscheme tokyonight]]
require("config.keymaps")
require("config.autocmds")
