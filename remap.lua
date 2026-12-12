
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", {
  desc = "Move visual selected lines one line below ↓"
})

vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", {
  desc = "Move visual selected lines one line above ↑"
})

vim.keymap.set("n", "<leader><C-d>", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], {
  desc = "Find current word and replace it."
})

vim.keymap.set("n", "<leader><C-t>", "<ESC>:25spl|terminal<CR>i", {
  desc = "Find current word and replace it."
})

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlights text when yanking",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

vim.keymap.set("n", "<F3>", ":NvimTreeToggle<CR>", {
  desc = "Show files tree."
})
vim.keymap.set("v", "<F3>", ":NvimTreeToggle<CR>", {
  desc = "Show files tree."
})
vim.keymap.set("i", "<F3>", ":NvimTreeToggle<CR>", {
  desc = "Show files tree."
})

vim.api.nvim_set_keymap(
  'n', "<leader>gg", "<cmd>Neogit<CR>", {
  desc = "Show Neogit UI"
})

vim.keymap.set("n", "<leader>e", ":NvimTreeFindFileToggle<CR>", {
  desc = "Show current file in files tree."
})
vim.keymap.set("v", "<leader>e", ":NvimTreeFindFileToggle<CR>", {
  desc = "Show current file in files tree."
})

vim.api.nvim_set_keymap('n', 'tt', [[:tabnew <space>]], { noremap = true, desc = "Create new tab" })

-- vim.api.nvim_set_keymap('n', '<leader>F', '<cmd>Telescope find_files<CR>', { noremap = true, silent = true })
-- vim.keymap.set('n', '<leader>ff', require('telescope.builtin').find_files, { desc = 'Telescope find files' })
-- vim.keymap.set('n', '<leader>fg', require('telescope.builtin').live_grep, { desc = 'Telescope live grep' })
-- vim.keymap.set('n', '<leader>fb', require('telescope.builtin').buffers, { desc = 'Telescope buffers' })
-- vim.keymap.set('n', '<leader>fh', require('telescope.builtin').help_tags, { desc = 'Telescope help tags' })

vim.api.nvim_set_keymap('n', '<leader>do', '<cmd>lua vim.diagnostic.open_float()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>d[', '<cmd>lua vim.diagnostic.goto_prev()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>d]', '<cmd>lua vim.diagnostic.goto_next()<CR>', { noremap = true, silent = true })
-- The following command requires plug-ins "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim", and optionally "kyazdani42/nvim-web-devicons" for icon support
vim.api.nvim_set_keymap('n', '<leader>dd', '<cmd>Telescope diagnostics<CR>', { noremap = true, silent = true })
-- If you don't want to use the telescope plug-in but still want to see all the errors/warnings, comment out the telescope line and uncomment this:
-- vim.api.nvim_set_keymap('n', '<leader>dd', '<cmd>lua vim.diagnostic.setloclist()<CR>', { noremap = true, silent = true })


-- Telescope
-- Archivos y contenido
map("n", "<C-p>",     tb("find_files"), "Buscar archivo")
map("n", "<leader>/", tb("live_grep"),  "Buscar texto en el proyecto")
map("n", "<leader>b", tb("buffers", { sort_mru = true, ignore_current_buffer = true }), "Buffers recientes")
map("n", "<leader>r", tb("oldfiles", { cwd_only = true }), "Archivos recientes del directorio")
map("n", "<leader>.", tb("resume"), "Reabrir la última búsqueda")

-- Palabra o selección (en visual usa una sola línea)
map("n", "<leader>*", tb("grep_string"), "Buscar palabra bajo el cursor")
map("x", "<leader>*", function()
  local region = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = vim.fn.mode() })
  local text = region[1] or ""
  vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "nx", false)
  require("telescope.builtin").grep_string({ search = text })
end, "Buscar selección")

-- Ayuda y descubrimiento
map("n", "<leader>k", tb("keymaps", { modes = { "n", "x" }, show_plug = false }), "Buscar atajos")
map("n", "<leader>p", tb("commands"), "Paleta de comandos")

-- Recorrido
map("n", "<leader>j", tb("jumplist"), "Historial de saltos")

-- Símbolos y diagnósticos (necesitan un LSP activo en el buffer)
map("n", "<leader>s", tb("lsp_document_symbols"),          "Símbolos del archivo")
map("n", "<leader>S", tb("lsp_dynamic_workspace_symbols"), "Símbolos del proyecto")
map("n", "<leader>d", tb("diagnostics", { bufnr = 0 }),    "Diagnósticos del archivo")
map("n", "<leader>D", tb("diagnostics"),                   "Diagnósticos del proyecto")

-- Git
map("n", "<leader>gs", tb("git_status"),   "Git: archivos modificados")
map("n", "<leader>gh", tb("git_bcommits"), "Git: historial del archivo")

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local function lmap(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
    end
    lmap("<leader>gd", vim.lsp.buf.definition, "Ir a la definición")
    lmap("<leader>=", function() vim.lsp.buf.format({ async = true }) end, "Formatear con LSP")
  end,
})


-- Harpoon
--
local harpoon = require('harpoon');
map("n", "<leader>a", function() harpoon:list():add() end, "Harpoon: marcar archivo")
map("n", "<leader>h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, "Harpoon: menú")

for i = 1, 4 do
  map("n", "<leader>" .. i, function() harpoon:list():select(i) end, "Harpoon: archivo " .. i)
end

-- Alternar con el archivo anterior
map("n", "<leader><Tab>", "<C-^>", "Alternar con el archivo anterior")
map("n", "bn", ":bnext<CR>", "siguiente buffer")
map("n", "bv", ":bprevious<CR>", "siguiente anterior")

-- Git 
local gs = require("gitsigns")
map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Git: blame de la linea")


