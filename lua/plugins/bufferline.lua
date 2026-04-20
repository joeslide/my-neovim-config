return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons",
  event = "VeryLazy",
  keys = {
    -- Navigation
    { "<Tab>",   "<Cmd>BufferLineCycleNext<CR>", desc = "Next Buffer" },
    { "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>", desc = "Previous Buffer" },
    { "]b",      "<Cmd>BufferLineCycleNext<CR>", desc = "Next Buffer" },
    { "[b",      "<Cmd>BufferLineCyclePrev<CR>", desc = "Previous Buffer" },

    -- Reordering buffers (new!)
    { "<leader>b>", "<Cmd>BufferLineMoveNext<CR>",  desc = "Move Buffer Right" },
    { "<leader>b<", "<Cmd>BufferLineMovePrev<CR>",  desc = "Move Buffer Left" },

    -- Pinning & closing
    { "<leader>bp", "<Cmd>BufferLineTogglePin<CR>", desc = "Toggle Pin Buffer" },
    { "<leader>bP", "<Cmd>BufferLineGroupClose ungrouped<CR>", desc = "Close Unpinned Buffers" },
    { "<leader>bd", "<Cmd>bd<CR>", desc = "Close Current Buffer" },
  },
  opts = {
    options = {
      mode = "tabs",                    -- Change to "tabs" if you prefer tabpages (see section 3 below)
      separator_style = "slant",
      show_buffer_close_icons = true,
      show_close_icon = false,
      diagnostics = "nvim_lsp",
      diagnostics_indicator = function(count, level)
        local icon = level:match("error") and " " or " "
        return " " .. icon .. count
      end,

      -- Offsets for sidebars (improved for both NvimTree and Neo-tree)
      offsets = {
        {
          filetype = "NvimTree",
          text = "File Explorer",
          text_align = "left",
          separator = true,
        },
        {
          filetype = "neo-tree",
          text = "Neo-tree",
          text_align = "left",
          separator = true,
          highlight = "Directory",   -- nice highlight for neo-tree
        },
      },

      hover = {
        enabled = true,
        delay = 150,
        reveal = { "close" },
      },
    },
  },
}