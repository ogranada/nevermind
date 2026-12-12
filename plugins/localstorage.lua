return {
  "ogranada/localStorage.nvim",
  lazy = false,
  config = function ()
    local localStorage = require('localStorage')
    localStorage.setup();
    local colorscheme = localStorage.api.getItem("colorscheme", false)
    if colorscheme then
      pcall(vim.cmd.colorscheme, colorscheme)
    end
  end
}
