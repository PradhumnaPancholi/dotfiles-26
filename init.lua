-- Sets the leader key to the spacebar
vim.g.mapleader = " "

-- For better colors and themes
vim.opt.termguicolors = true
-- Display line and relative numbers
vim.opt.number = true
vim.opt.relativenumber = false

-- Configure tabs and indentation
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.autoindent = true

-- Enable mouse support
vim.opt.mouse = "a"

-- Highlight search results
vim.opt.incsearch = true
vim.opt.hlsearch = true

-- Make yank (copy) use the system clipboard
vim.opt.clipboard = "unnamedplus"


---netrw-----------------
-- Keybinding for a vertical split netrw
vim.keymap.set("n", "<leader>e", ":Vexplore<cr>", { desc = "Explorer (netrw)" })
---------------------

-- bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

--------------------------------------------------------------
--------------------------------------------------------------
---------PLUGINS-------------
require("lazy").setup({
  --- Diagnostics---------
  { import = "plugins.diagnostics" },
  { import = "plugins.lsp" },
  { import = "plugins.themes" },
  { import = "plugins.codeium" },
  { import = "plugins.markdown" },
  { import = "plugins.opencode" },
  { import = "plugins.terminal" },
  { import = "plugins.telescope" },
  { import = "plugins.conform" },
  {

    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = "BufReadPost",
    opts = {
      ensure_installed = {
        "javascript", "typescript", "tsx",
        "go", "python", "solidity",
        "lua", "vim", "json", "html", "css"
      },
      highlight = { enable = true },
      indent = { enable = true },
    },
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end
  },
  -- Terminal ---
  -- Auto closing pairs
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = true, -- Use treesitter for smarter closing
      disable_filetype = { "TelescopePrompt" },
      fast_wrap = {},  -- <Alt-e> to wrap selection
    },
    config = function(_, opts)
      require("nvim-autopairs").setup(opts)
    end
  },
})

-- LSP Keymaps
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', {}),
  callback = function(ev)
    local opts = { buffer = ev.buf }

    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', '<leader>h', vim.lsp.buf.signature_help, opts)
    vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, opts)
    vim.keymap.set('n', ']d', vim.diagnostic.goto_next, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
  end,
})
