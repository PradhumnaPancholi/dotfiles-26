--fuzzy finder: telescope
return {
  "nvim-telescope/telescope.nvim",
  tag = "0.1.8", -- Use the latest release tag for stability
  dependencies = { "nvim-lua/plenary.nvim" },
  file_ignore_patterns = {},
  opts = {
    pickers = {
      find_files = {
        hidden = true, -- set to true to show hidden Files
      },
      live_grep = {
        hidden = true, -- set to true to show hidden files
      },
    },
  },
  keys = {
    { "<leader>f", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
  },
}
