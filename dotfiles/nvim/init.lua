-- apariencia
vim.opt.termguicolors = true
vim.opt.background = "dark"
vim.opt.number = true
vim.cmd.colorscheme("vim")

-- sangría
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
-- resaltado de sintaxis
vim.cmd("syntax enable")
vim.cmd("filetype plugin indent on")

-- desactivor el explorador predeterminado
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
-- explorador de archivos
require("nvim-tree").setup({
  view = {
    width = 28,
  },
  renderer = {
    indent_markers = {
      enable = true,
    },
  },
})
--
-- navegar entre vntanas
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-l>", "<C-w>l")
-- abrir y cerrar el explorador
vim.keymap.set("n", "<C-n>", "<cmd>NvimTreeToggle<CR>")