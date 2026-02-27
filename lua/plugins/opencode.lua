return {
  "sudo-tee/opencode.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    require("opencode").setup({
      default_global_keymaps = false,
      show_diff = true,
      ask_before_overwrite = true,
      ask_permissions = true,
      diff = {
        style = "split",
        context_lines = 3, -- Number of context lines to show
        highlight = true
      },
      provider = {
        type = "openai",
        api_key = "sk_key",
        api_base = "http://localhost:11434/v1",
        model = "mistral:7b",
      },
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
