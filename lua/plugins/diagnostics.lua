return {
  -- Diagnostic configuration
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- Configure diagnostic appearance
      vim.diagnostic.config({
        virtual_text = false,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
        float = {
          focusable = false,
          style = "minimal",
          border = "rounded",
          source = "always",
          header = "",
          prefix = "",
        },
        -- Diagnostic signs in gutter
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.HINT] = "󰌶 ",
            [vim.diagnostic.severity.INFO] = " ",
          },
        },
      })

      -- Auto-show diagnostic hover on cursor hold
      vim.o.updatetime = 250
      local diagnostic_float_group = vim.api.nvim_create_augroup("DiagnosticFloat", { clear = true })

      vim.api.nvim_create_autocmd("CursorHold", {
        group = diagnostic_float_group,
        callback = function()
          vim.diagnostic.open_float({ scope = "cursor" })
        end,
      })

      -- Keymaps
      vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })
      vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
      vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
      vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Add to loclist" })
    end,
  },
}
