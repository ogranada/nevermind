return {
  "zaldih/themery.nvim",
  lazy = false,
  config = function()
    local colorschemes = vim.fn.getcompletion('', 'color')
    local themery = require("themery");
    local themes = mergeTables(
      {
      },
      colorschemes
    )
    themery.setup({
      themes = themes,
      livePreview = true,
    })
  end
}

