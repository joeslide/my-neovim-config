-- lua/plugins/telescope.lua
return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Telescope",
    version = false,        -- use latest main branch (recommended after the breaking change)
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<CR>",  desc = "Find Files" },
      { "<leader>fg", "<cmd>Telescope live_grep<CR>",   desc = "Live Grep" },
      { "<leader>fb", "<cmd>Telescope buffers<CR>",     desc = "Find Buffers" },
      { "<leader>fh", "<cmd>Telescope help_tags<CR>",   desc = "Help Tags" },
      { "<leader>fd", "<cmd>Telescope diagnostics<CR>", desc = "Diagnostics" },
    },
    opts = {
      defaults = {
        layout_strategy = "horizontal",
        sorting_strategy = "ascending",
        border = true,
        prompt_prefix = "   ",
        selection_caret = "   ",
        path_display = { "truncate" },
        mappings = {
          i = {
            ["<C-u>"] = false,   -- clear line instead of scroll
          },
        },
      },
    },
  },
}