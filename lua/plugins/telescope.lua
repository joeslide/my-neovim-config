return {
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      local telescope = require("telescope")
      local builtin = require("telescope.builtin")

      telescope.setup({
        defaults = {
          mappings = {
            i = {
              ["<C-k>"] = require("telescope.actions").move_selection_previous,
              ["<C-j>"] = require("telescope.actions").move_selection_next,
            },
          },
        },
      })

      local opts= { noremap = true, silent = true }
      vim.keymap.set("n", "<leader>ff", builtin.find_files, vim.tbl_extend("force", opts, { desc = "Find files" }))
      vim.keymap.set("n", "<leader>fg", builtin.live_grep,  vim.tbl_extend("force", opts, { desc = "Live grep" }))
      vim.keymap.set("n", "<leader>fb", builtin.buffers,    vim.tbl_extend("force", opts, { desc = "Buffers" }))
      vim.keymap.set("n", "<leader>fh", builtin.help_tags,  vim.tbl_extend("force", opts, { desc = "Help tags" }))
      vim.keymap.set("n", "<leader>fr", builtin.oldfiles,   vim.tbl_extend("force", opts, { desc = "Recent files" }))
      vim.keymap.set("n", "<leader>fd", builtin.diagnostics, vim.tbl_extend("force", opts, { desc = "Diagnostics" }))
    end,
  },
}
