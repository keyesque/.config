vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.tabstop = 4
vim.opt.swapfile = false
vim.opt.termguicolors = true
vim.opt.mouse = ""
vim.opt.termguicolors = true
vim.g.mapleader = " "
vim.opt.winborder = "rounded"

vim.keymap.set('n', '<leader>o', ':update<CR> :source<CR>')
vim.keymap.set('n', '<leader>q', ':quit<CR>')

vim.keymap.set({'n', 'v', 'x'}, '<leader>y', '"+y<CR>')
vim.keymap.set({'n', 'v', 'x'}, '<leader>d', '"+d<CR>')

-- add-ons
vim.pack.add({
		{src = "https://github.com/vague2k/vague.nvim"},
		{src = "https://github.com/stevearc/oil.nvim"},
		{src = "https://github.com/echasnovski/mini.pick"},
		{src = "https://github.com/neovim/nvim-lspconfig"},
		{src = "https://github.com/mason-org/mason.nvim"},
		{src = "https://github.com/nvim-treesitter/nvim-treesitter"},
		{src = "https://github.com/nvim-lua/plenary.nvim"},
		{src = "https://github.com/nvim-telescope/telescope.nvim"}
})

require "mini.pick".setup()
require "oil".setup()
require "mason".setup()
require "nvim-treesitter".setup()

vim.keymap.set('n', '<leader><space>', ":Telescope find_files<CR>")
vim.keymap.set('n', '<leader>h', ":Pick help<CR>")
vim.keymap.set('n', '<leader>e', ":Oil<CR>")

-- tabs
vim.keymap.set('n', '<leader>n', ":tabnew<CR>")
vim.keymap.set('n', '<leader>x', ":tabclose<CR>")

vim.lsp.enable({lua_ls})
vim.keymap.set('n', '<leader>f', vim.lsp.buf.format)

vim.cmd("colorscheme vague")
vim.cmd(":hi statusline guibg=NONE")
