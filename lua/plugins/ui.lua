-- lua/plugins/ui.lua
return {
  -- Bufferline
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    event = "VeryLazy",
    keys = {
      { "<Tab>",   "<Cmd>BufferLineCycleNext<CR>", desc = "Next Buffer" },
      { "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>", desc = "Previous Buffer" },
      { "]b",      "<Cmd>BufferLineCycleNext<CR>", desc = "Next Buffer" },
      { "[b",      "<Cmd>BufferLineCyclePrev<CR>", desc = "Previous Buffer" },
      { "<leader>b>", "<Cmd>BufferLineMoveNext<CR>",  desc = "Move Buffer Right" },
      { "<leader>b<", "<Cmd>BufferLineMovePrev<CR>",  desc = "Move Buffer Left" },
      { "<leader>bp", "<Cmd>BufferLineTogglePin<CR>", desc = "Toggle Pin Buffer" },
      { "<leader>bP", "<Cmd>BufferLineGroupClose ungrouped<CR>", desc = "Close Unpinned Buffers" },
      { "<leader>bd", "<Cmd>bd<CR>", desc = "Close Current Buffer" },
    },
    opts = {
      options = {
        mode = "buffers",
        separator_style = "slant",
        show_buffer_close_icons = true,
        show_close_icon = false,
        diagnostics = "nvim_lsp",
        offsets = {
          { filetype = "neo-tree", text = "Neo-tree", text_align = "left", separator = true, highlight = "Directory" },
        },
        hover = { enabled = true, delay = 150, reveal = { "close" } },
      },
    },
  },

  -- Neo-tree
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    cmd = "Neotree",
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<CR>", desc = "Toggle Neo-tree" },
      { "<leader>o", "<cmd>Neotree focus<CR>", desc = "Focus Neo-tree" },
    },
    opts = {
      filesystem = {
        window = { width = 30 },
        follow_current_file = { enabled = true },
      },
    },
  },
}