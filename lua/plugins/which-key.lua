-- lua/plugins/whichkey.lua
return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      delay = 500,
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)

      -- Register key group prefixes
      wk.add({
        { "<leader>c", group = "Copilot" },           -- Changed from "Copilot" to "CopilotChat" is optional
        { "<leader>f", group = "Find (Telescope)" },

        -- ==================== COPILOTCHAT SPECIFIC ====================
        { "<leader>cc", desc = "Toggle chat" },
        { "<leader>cq", desc = "Quick chat" },
        { "<leader>ce", desc = "Explain code" },
        { "<leader>cr", desc = "Review code" },
        { "<leader>cf", desc = "Fix code" },
        { "<leader>cd", desc = "Generate docs" },
        { "<leader>cs", desc = "Commit message" },
        { "<leader>ct", desc = "Generate tests" },
        { "<leader>co", desc = "Optimize code" },
        { "<leader>cx", desc = "Reset / Clear chat" },
      })
    end,
  },
}
