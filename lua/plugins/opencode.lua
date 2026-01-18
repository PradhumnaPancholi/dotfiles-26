return {
  "sudo-tee/opencode.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    require("opencode").setup({
      default_global_keymaps = false,
      keymap = {
        editor = {
          ['<leader>0'] = { 'toggle', desc = 'Toggle Opencode' },
          ['<leader>s'] = { 'select_session', desc = 'Select Session' },
          ['<leader>n'] = { 'open_input_new_session', desc = 'New Session' },
          ['<leader>a'] = { 'quick_chat', mode = { 'n', 'x' }, desc = 'Quick Chat (Inline)' },
        },
      },
      ui = {
        position = "right",
        window_width = 0.40,
        input_height = 0.15,
        icons = {
          preset = "nerdfonts",
        },
      },
    })
  end,
}
