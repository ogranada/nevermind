local curDir = get_script_dir()
local filenames = scandir(curDir)

local simple_plugins = {
  { "folke/tokyonight.nvim",  lazy = false },
  { "rose-pine/neovim",       lazy = false },
  { "EdenEast/nightfox.nvim", lazy = false, name = "nightfox" } ,
  { "catppuccin/nvim",        lazy = false, name = "catppuccin" },
  { "kungfusheep/mfd.nvim",   lazy = false, name = "mfd" },
}


local function load_plugins(ignore)
  local loadedPlugins = {}

  for index, value in ipairs(filenames) do
    if not array_contains_item(ignore, value) then
      local name = value:gsub(".lua", "")
      local plugin_path = PKNAME .. ".plugins." .. name
      local module_content = require(plugin_path)
      loadedPlugins[#loadedPlugins + 1] = module_content
    end
  end
  local plugins = mergeTables(simple_plugins, loadedPlugins)

  return plugins
end

return load_plugins({"init.lua", "base.lua"})

