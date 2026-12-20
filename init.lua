-- ==========================================
-- OPTIONS
-- ==========================================
vim.g.mapleader = " "
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.wrap = false
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.swapfile = false
vim.opt.mouse = ""
vim.opt.winborder = "rounded"
vim.opt.scrolloff = 8
vim.opt.termguicolors = true

vim.opt.completeopt = "menu,menuone,noselect,popup"
vim.opt.grepprg = "grep -rnIH --exclude-dir=.git $* ."
vim.opt.grepformat = "%f:%l:%m"

-- ==========================================
-- PLUGINS
-- ==========================================
vim.pack.add({
  -- Theme
  { src = "https://github.com/bluz71/vim-moonfly-colors", name = "moonfly" },

  -- File explorer
  { src = "https://github.com/stevearc/oil.nvim" },

  -- Pickers
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
  { src = "https://github.com/nvim-lua/plenary.nvim" },

  -- LSP
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/mason-org/mason.nvim" },

  -- Syntax highlighting
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },

  -- Auto-close brackets and quotes
  { src = "https://github.com/windwp/nvim-autopairs" },
})

-- ==========================================
-- PLUGIN SETUP
-- ==========================================
require("oil").setup()
require("mason").setup()
require("nvim-treesitter").setup()
require("nvim-autopairs").setup()

-- ==========================================
-- THEME
-- ==========================================
vim.cmd.colorscheme("moonfly")

-- Transparent statusline
vim.api.nvim_set_hl(0, "StatusLine", { bg = "NONE" })
vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "NONE" })

-- ==========================================
-- KEYMAPS
-- ==========================================
vim.keymap.set("n", "<leader><space>", ":Telescope find_files<CR>")
vim.keymap.set("n", "<leader>h", ":Telescope help_tags<CR>")
vim.keymap.set("n", "-", "<Cmd>Oil<CR>")
vim.keymap.set("n", "<leader>o", ":!dotnet run < test.jl<CR>")
vim.keymap.set("n", "<leader>c", ":e ~/.config/nvim/init.lua<CR>")
vim.keymap.set("n", "<leader>t", ":tabnew<CR>")
vim.keymap.set("n", "<leader>x", ":tabclose<CR>")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y')
vim.keymap.set("n", "<leader>e", function()
  vim.diagnostic.open_float({ focus = false })
end)

-- ==========================================
-- LSP
-- ==========================================
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("my.lsp", { clear = true }),

  callback = function(args)
    -- K shows documentation
    vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = args.buf })

    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))

    if client:supports_method("textDocument/completion") then
      -- Make every printable character open the completion menu
      local chars = {}
      for i = 32, 126 do
        table.insert(chars, string.char(i))
      end
      client.server_capabilities.completionProvider.triggerCharacters = chars

      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
    end
  end,
})

vim.lsp.enable({
  "lua_ls",
  "pyright",
  "clangd",
  "csharp_ls",
})

-- ==========================================
-- GREP
-- ==========================================
local function project_grep(pattern)
  if pattern == nil or pattern == "" then return end

  vim.cmd("silent grep! " .. vim.fn.shellescape(pattern, 1))
  vim.cmd("copen")

  -- Inside the results list: Enter jumps and closes, q closes
  local opts = { buffer = true, silent = true }

  vim.keymap.set("n", "<CR>", function()
    vim.cmd("cc " .. vim.fn.line("."))
    vim.cmd("cclose")
  end, opts)

  vim.keymap.set("n", "q", "<Cmd>cclose<CR>", opts)
  vim.keymap.set("n", "<leader>g", "<Cmd>cclose<CR>", opts)
  vim.keymap.set("n", "<leader>G", "<Cmd>cclose<CR>", opts)
end

vim.keymap.set("n", "<leader>g", function()
  project_grep(vim.fn.input("grep: "))
end, { desc = "Grep project" })

vim.keymap.set("n", "<leader>G", function()
  project_grep(vim.fn.expand("<cword>"))
end, { desc = "Grep word under cursor" })
