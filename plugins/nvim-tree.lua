local function tree_on_attach(bufnr)
  local api = require("nvim-tree.api")
  api.config.mappings.default_on_attach(bufnr)

  local function node_dir()
    local node = api.tree.get_node_under_cursor()
    if not node or not node.absolute_path then
      return vim.uv.cwd()
    end
    if node.type == "directory" then
      return node.absolute_path
    end
    return vim.fn.fnamemodify(node.absolute_path, ":h")
  end

  local function tmap(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, {
      desc = "nvim-tree: " .. desc,
      buffer = bufnr,
      noremap = true,
      silent = true,
      nowait = true,
    })
  end

  -- <C-k> en el árbol era "info"; se elimina para que suba de ventana.
  pcall(vim.keymap.del, "n", "<C-k>", { buffer = bufnr })
  tmap("gk", api.node.show_info_popup, "Info del nodo")

  -- Mismos atajos que fuera del árbol, acotados a la carpeta bajo el cursor.
  tmap("<C-p>", function()
    local dir = node_dir()
    api.tree.close()
    require("telescope.builtin").find_files({ cwd = dir })
  end, "Buscar archivo en esta carpeta")

  tmap("<leader>/", function()
    local dir = node_dir()
    api.tree.close()
    require("telescope.builtin").live_grep({ cwd = dir })
  end, "Buscar texto en esta carpeta")

  tmap("<leader>c.", function()
    local dir = node_dir()
    vim.cmd("tcd " .. vim.fn.fnameescape(dir))
    vim.notify("tcd → " .. dir)
  end, "Fijar el tab en esta carpeta")
end


return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  lazy = false,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("nvim-tree").setup({
      on_attach = tree_on_attach,
      update_focused_file = { enable = true },
      sync_root_with_cwd = true,
      actions = {
        open_file = { quit_on_open = true }, -- el árbol se cierra al abrir un archivo
      },
      sort = {
        sorter = "case_sensitive",
      },
      view = {
        width = 40,
      },
      renderer = {
        group_empty = true,
        highlight_git = true,
      },
      filters = {
        dotfiles = true,
      },
    })
  end,
}

