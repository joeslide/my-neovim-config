return {
  "kevinhwang91/nvim-ufo",
  dependencies = { "kevinhwang91/promise-async" },
  event = "BufReadPost", -- Load when opening a file
  opts = {
    -- Options for nvim-ufo (e.g., use LSP as the provider)
    provider_selector = function(bufnr, filetype, buftype)
      return { "lsp", "indent" }
    end,
  },
  
  keys = {
    { "zR", function() require("ufo").openAllFolds() end, desc = "Open all folds" },
    { "zM", function() require("ufo").closeAllFolds() end, desc = "Close all folds" },
  },

  config = function(_, opts)
    -- Required Neovim options for folding
    vim.o.foldcolumn = "1" -- '0' is not bad
    vim.o.foldlevel = 99 -- Using ufo requires a large value
    vim.o.foldlevelstart = 99
    vim.o.foldenable = true

    -- Initialize ufo
    require("ufo").setup(opts)
  end,
}
