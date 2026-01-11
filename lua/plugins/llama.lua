-- ~/.config/nvim/lua/plugins/ai.lua

local M = {}

-- Auto-start Ollama silently
function M.start_ollama()
  local handle = io.popen("pgrep -f 'ollama serve' 2>/dev/null")
  if handle:read("*a") == "" then
    vim.fn.jobstart("ollama serve > /dev/null 2>&1 &", {
      detach = true,
    })
  end
  handle:close()
end

return {
  {
    "nomnivore/ollama.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      -- Start Ollama in background
      M.start_ollama()
      
      -- Setup Ollama.nvim
      require("ollama").setup({
        -- Model for TypeScript/Go (pick one)
        model = "codellama:7b",  -- Best for code
        -- model = "mistral:7b",  -- Faster, good chat
        -- model = "llama3.2",    -- Balanced
        
        -- Server URL
        url = "http://127.0.0.1:11434",
        
        -- UI settings
        float = {
          border = "rounded",
          width = 0.8,
          height = 0.7,
        },
      })
    end,
    keys = {
      -- Chat: <leader>c
      { "<leader>c", "<cmd>Ollama<CR>", desc = "Ollama Chat" },
      
      -- Inline edit: Select text, <leader>a
      { "<leader>a", "<cmd>OllamaPrompt<CR>", mode = "v", desc = "Ollama Edit" },
      
      -- Quick actions (optional)
      { "<leader>ae", "<cmd>OllamaExplain<CR>", mode = "v", desc = "Explain Code" },
      { "<leader>ar", "<cmd>OllamaRefactor<CR>", mode = "v", desc = "Refactor Code" },
    },
  },
}
