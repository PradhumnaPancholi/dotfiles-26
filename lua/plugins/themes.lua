-- ~/.config/nvim/lua/plugins/themes.lua

return {
{
  "vague-theme/vague.nvim",
  lazy = false, -- make sure we load this during startup if it is your main colorscheme
  priority = 1000, -- make sure to load this before all the other plugins
  config = function()
    -- NOTE: you do not need to call setup if you don't want to.
    require("vague").setup({
      -- optional configuration here
    })
    vim.cmd("colorscheme vague")
  end
},
  -- Gruvbox Material (your current theme)
  {
    "sainnhe/gruvbox-material",
    lazy = false,
    priority = 1000,
    config = function()
      vim.g.gruvbox_material_background = 'hard'
      vim.g.gruvbox_material_better_performance = 1
      -- UNCOMMENT THIS LINE TO USE GRUVBOX:
      -- vim.cmd("colorscheme gruvbox-material")
    end,
  },
  
  -- Kanagawa (minimal, great for TypeScript/Go)
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("kanagawa").setup({
        compile = true,
        theme = "wave",
      })
      -- UNCOMMENT THIS LINE TO USE KANAGAWA:
      --vim.cmd.colorscheme("kanagawa")
    end,
  },
  
  -- Tokyo Night (another good option for TypeScript/Go)
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyonight").setup({
        style = "storm",
        transparent = false,
      })
      -- UNCOMMENT THIS LINE TO USE TOKYONIGHT:
      -- vim.cmd.colorscheme("tokyonight")
    end,
  },
  
  -- Catppuccin (modern theme)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
      })
      -- UNCOMMENT THIS LINE TO USE CATPPUCCIN:
      -- vim.cmd.colorscheme("catppuccin")
    end,
  },
}
