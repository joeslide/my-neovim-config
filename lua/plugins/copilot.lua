return {
  -- GitHub Copilot inline completions
  {
    "github/copilot.vim",
    lazy = false,
    init = function()
      -- Free <Tab> for nvim-cmp; accept Copilot suggestion with <M-l>
      vim.g.copilot_no_tab_map = true
    end,
    config = function()
      vim.keymap.set("i", "<M-l>", 'copilot#Accept("")', { expr = true, replace_keycodes = false })
    end,
  },

  -- CopilotChat - AI chat panel
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      { "github/copilot.vim" },
      { "nvim-lua/plenary.nvim" },
    },
    opts = {
      window = {
        layout = "vertical",
        width = 0.4,
      },
    },
    keys = {
      { "<leader>cc", "<cmd>CopilotChatToggle<cr>",  desc = "Toggle CopilotChat" },
      { "<leader>ce", "<cmd>CopilotChatExplain<cr>", desc = "Explain code",      mode = { "n", "v" } },
      { "<leader>cf", "<cmd>CopilotChatFix<cr>",     desc = "Fix code",          mode = { "n", "v" } },
      { "<leader>cr", "<cmd>CopilotChatReview<cr>",  desc = "Review code",       mode = { "n", "v" } },
      { "<leader>ct", "<cmd>CopilotChatTests<cr>",   desc = "Generate tests",    mode = { "n", "v" } },
      { "<leader>co", "<cmd>CopilotChatOptimize<cr>",desc = "Optimize code",     mode = { "n", "v" } },
    },
  },
}
