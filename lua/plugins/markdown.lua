return {
  'MeanderingProgrammer/render-markdown.nvim',
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
    'nvim-mini/mini.icons' -- or 'nvim-tree/nvim-web-devicons'
  },
  opts = {
    -- Minimal config to start
    enabled = true,
    render_modes = { 'n', 'c', 't' }, -- Normal, Command-line, Terminal modes
  }
}
