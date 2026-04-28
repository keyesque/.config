vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.swapfile = false
vim.opt.termguicolors = true
vim.opt.mouse = ""
vim.opt.termguicolors = true
vim.g.mapleader = " "
vim.opt.winborder = "rounded"

vim.keymap.set('n', '<leader>o', ':update<CR> :source<CR>')
vim.keymap.set('n', '<leader>q', ':quit<CR>')

vim.keymap.set({ 'n', 'v', 'x' }, '<leader>y', '"+y<CR>')
vim.keymap.set({ 'n', 'v', 'x' }, '<leader>d', '"+d<CR>')

-- plugins
vim.pack.add({
	{ src = "https://github.com/vague2k/vague.nvim" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/echasnovski/mini.pick" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope.nvim" },
	{ src = "https://github.com/chomosuke/typst-preview.nvim" },
	{ src = "https://github.com/AlexvZyl/nordic.nvim" },
	{ src = "https://github.com/m4xshen/autoclose.nvim" },
})

require "mini.pick".setup()
require "oil".setup()
require "mason".setup()
require "nvim-treesitter".setup()

-- keymaps
vim.keymap.set('n', '<leader><space>', ":Telescope find_files<CR>")
vim.keymap.set('n', '<leader>h', ":Pick help<CR>")
vim.keymap.set('n', '<leader>e', ":Oil<CR>")
vim.keymap.set('n', '<leader>c', ":e ~/.config/nvim/init.lua<CR>")

-- tab
vim.keymap.set('n', '<leader>t', ":tabnew<CR>")
vim.keymap.set('n', '<leader>x', ":tabclose<CR>")

-- typst 
vim.keymap.set('n', '<leader>p', ":TypstPreview<CR>")

-- c compiler
vim.api.nvim_create_user_command(
    "CompileC",
    function()
        local file = vim.fn.expand("%:p")
        local output = vim.fn.expand("%:p:r")   
        vim.cmd("write")                       
        local cmd = string.format("gcc %s -o %s && %s", file, output, output)
        vim.cmd("!" .. cmd)
    end,
    {}
)

vim.keymap.set('n', '<leader>o', ":CompileC<CR>")

-- lsp attach
vim.api.nvim_create_autocmd('LspAttach', {
	group = vim.api.nvim_create_augroup('my.lsp', {}),
	callback = function(args)
		local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
		if client:supports_method('textDocument/completion') then
			local chars = {}; for i = 32, 126 do table.insert(chars, string.char(i)) end
			client.server_capabilities.completionProvider.triggerCharacters = chars
			vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
		end
	end,
})

-- enabled lsp
vim.lsp.enable({
	"lua_ls",
	"pyright",
	"tinymist",
	"clangd",
	"omnisharp"
})

-- auto close
vim.cmd [[set completeopt+=menuone,noselect,popup]]
vim.keymap.set('n', '<leader>f', vim.lsp.buf.format)
require("autoclose").setup({
   keys = {
      [">"] = { escape = false, close = false, pair = "<>", disabled_filetypes = {} },
   },
})

-- lsp comfort thingy
vim.keymap.set("n", "<leader>k", function()
  vim.diagnostic.open_float(nil, {
    focus = false,
    border = "rounded",
  })
end)

-- themes
vim.cmd("colorscheme nordic")
vim.cmd(":hi statusline guibg=NONE")
