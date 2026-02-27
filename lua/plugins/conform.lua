return
{
  "stevearc/conform.nvim",
  event = "BufWritePre",   -- Load just before save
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
      yaml = { "prettier" },
      yml = { "prettier" },
      toml = { "taplo" },
      lua = { "stylua" },
    },
  },
  config = function(_, opts)
    require("conform").setup(opts)
  end
}
