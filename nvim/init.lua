vim.o.number = true
vim.o.relativenumber = true
vim.o.scrolloff = 8
vim.o.guicursor = ""
vim.o.signcolumn = 'yes'
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.wrap = false
vim.o.hlsearch = false
vim.o.smartcase = true
vim.o.ignorecase = true
vim.o.mouse = 'nvi'
vim.o.swapfile = false
vim.o.completeopt = "menuone,noselect,popup"
vim.o.termguicolors = true
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 30
vim.g.netrw_liststyle = 0

vim.g.mapleader = " "

-- Set explorer to Space+e
vim.keymap.set("n", "<leader>e", ":Ex<CR>", { desc = "Open File Explorer" })
vim.keymap.set('n', '<leader>f', function()
  vim.lsp.buf.format({ async = true })
end, { desc = "LSP Format File" })
vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'LSP Hover' })

-- Plugins to install
vim.pack.add({
  {
    src = "https://github.com/mason-org/mason.nvim",
    name = "mason"
  },
  {
    src = "https://github.com/neanias/everforest-nvim"
  },
  {
    src = 'https://github.com/nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate'
  },
  { src = 'https://github.com/neovim/nvim-lspconfig' },
})

-- Colorscheme setup
require("everforest").setup({
  background = 'medium',
  transparent_background_level = 1,
})
vim.cmd([[colorscheme everforest]])


-- LSP setup
require("mason").setup()

vim.lsp.inlay_hint.enable(true)
vim.lsp.codelens.enable(true)
vim.lsp.inline_completion.enable()
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  underline = true,
})
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
    end
  end,
})

vim.lsp.enable({ 'lua_ls', "vtsls", "svelte-language-server" })
