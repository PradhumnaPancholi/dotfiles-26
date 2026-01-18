return
{
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      direction = "float",
      shade_terminals = true,
    })
  end,
  keys = {
    { "<leader>t", "<cmd>ToggleTerm<cr>", desc = "Toggle Floating Terminal" },
    { "<Esc>",     "<cmd>ToggleTerm<cr>", mode = "t",                       desc = "Exit Terminal" },
  },
}
