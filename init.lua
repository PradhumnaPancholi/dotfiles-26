-- Sets the leader key to the spacebar
vim.g.mapleader = " "

-- For better colors and themes
vim.opt.termguicolors = true
-- Display line and relative numbers
vim.opt.number = true
vim.opt.relativenumber = true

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
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        direction = "float",
      })
    end,
    keys = {
      { "<leader>t", "<cmd>ToggleTerm<cr>", desc = "Toggle Floating Terminal" },
    },
  },
  -- Fuzzy Finder: Telescope
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8", -- Use the latest release tag for stability
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>f", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
      -- { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live Grep" },
      --{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find Buffers" },
      --{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help Tags" },
    },
  },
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
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- Load just before save
    opts = {
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
      formatters_by_ft = {
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        graphql = { "prettier" },
        lua = { "stylua" },
        python = { "black" },
        go = { "goimports", "gofmt" },
        solidity = { "prettier" },
      },
    },
    config = function(_, opts)
      require("conform").setup(opts)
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
