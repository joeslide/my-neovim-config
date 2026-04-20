-- lua/plugins/copilot.lua
return {
  {
    "github/copilot.vim",
    lazy = false,   -- already loading on start
  },

  {
    "CopilotC-Nvim/CopilotChat.nvim",
    branch = "canary",
    dependencies = { "github/copilot.vim", "nvim-lua/plenary.nvim" },
    cmd = "CopilotChat",
    keys = {
      { "<leader>cc", "<cmd>CopilotChatToggle<CR>", desc = "Copilot Chat Toggle" },
      { "<leader>ce", "<cmd>CopilotChatExplain<CR>", desc = "Copilot Explain" },
      { "<leader>cf", "<cmd>CopilotChatFix<CR>", desc = "Copilot Fix" },
    },
    opts = {
      debug = false,
    },
  },
}