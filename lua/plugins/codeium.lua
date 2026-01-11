return {
  "monkoose/neocodeium",
  dependencies = {
    "hrsh7th/nvim-cmp",
  },

  config = function()
    vim.schedule(function()
      local ok, neocodeium = pcall(require, "neocodeium")
      if ok then
        neocodeium.setup({
          -- Use cmp integration instead of virtual text
          enabled = true,
          filter = function(bufnr)
            -- Enable in all buffers
            return true
          end,
        })

        -- Keybindings - Tab handled by cmp automatically
        -- Just add navigation keybindings

        -- Cycle to next suggestion with Alt+]
        vim.keymap.set("i", "<M-]>", function()
          neocodeium.cycle_or_complete()
        end, { silent = true })

        -- Cycle to previous suggestion with Alt+[
        vim.keymap.set("i", "<M-[>", function()
          neocodeium.cycle_or_complete(-1)
        end, { silent = true })

        -- Accept current NeoCodeium suggestion with Alt+l
        vim.keymap.set("i", "<M-l>", function()
          if neocodeium.accept then
            neocodeium.accept()
          end
        end, { silent = true })

        -- Clear suggestion with Ctrl+]
        vim.keymap.set("i", "<C-]>", function()
          neocodeium.clear()
        end, { silent = true })
      else
        vim.notify("Failed to load neocodeium: " .. neocodeium, vim.log.levels.ERROR)
      end
    end)
  end,
}
