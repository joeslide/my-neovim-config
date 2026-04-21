return {
  "rcarriga/nvim-dap-ui",
  dependencies = { 
    "mfussenegger/nvim-dap", 
    "nvim-neotest/nvim-nio",
    "folke/lazydev.nvim", -- Add this if you want to use lazydev
  },
  config = function()
    local dap, dapui = require("dap"), require("dapui")
    -- setup code here
  end,
}