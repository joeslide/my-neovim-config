-- lua/plugins/copilotchat.lua
return {
  "CopilotC-Nvim/CopilotChat.nvim",
  branch = "main",
  dependencies = {
    { "zbirenbaum/copilot.lua" },
    { "nvim-lua/plenary.nvim" },
  },

  opts = {
    window = {
      layout = "vertical",   -- try "float" or "horizontal" if you prefer
      width = 0.45,
      border = "rounded",
    },

    chat = {
      keymaps = {
        close = "<C-c>",
        submit = "<CR>",
        reset = "<C-l>",
        accept_diff = "<C-y>",        -- ← Accept code suggestion / diff
        yank_diff = "gy",
        show_diff = "gd",
        jump_diff = "gj",
        quickfix_diffs = "gqd",
        quickfix_answers = "gqa",
        help = "gh",
      },
    },

    context = "buffers",  -- or "buffer", "selection", etc.
    auto_insert_mode = true,
  },

  config = function(_, opts)
    require("CopilotChat").setup(opts)
  end,

  -- Global keymaps (outside the chat window)
  keys = {
    -- Toggle
    { "<leader>cc", function() require("CopilotChat").toggle() end, desc = "CopilotChat: Toggle" },

    -- Quick ask
    { "<leader>cq", function()
      local input = vim.fn.input("Quick Chat: ")
      if input ~= "" then
        require("CopilotChat").ask(input)
      end
    end, desc = "CopilotChat: Quick Chat" },

    -- Common actions (normal + visual)
    { "<leader>ce", "<cmd>CopilotChatExplain<CR>",  mode = { "n", "v" }, desc = "CopilotChat: Explain" },
    { "<leader>cr", "<cmd>CopilotChatReview<CR>",   mode = { "n", "v" }, desc = "CopilotChat: Review" },
    { "<leader>cf", "<cmd>CopilotChatFix<CR>",      mode = { "n", "v" }, desc = "CopilotChat: Fix" },
    { "<leader>cd", "<cmd>CopilotChatDocs<CR>",     mode = { "n", "v" }, desc = "CopilotChat: Docs" },
    { "<leader>cs", "<cmd>CopilotChatCommit<CR>",   mode = { "n", "v" }, desc = "CopilotChat: Commit msg" },
    { "<leader>ct", "<cmd>CopilotChatTests<CR>",    mode = { "n", "v" }, desc = "CopilotChat: Tests" },
    { "<leader>co", "<cmd>CopilotChatOptimize<CR>", mode = { "n", "v" }, desc = "CopilotChat: Optimize" },

    -- Reset
    { "<leader>cx", function() require("CopilotChat").reset() end, desc = "CopilotChat: Reset" },
  },
}