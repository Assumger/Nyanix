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
-- barra de archivos abiertos
require("bufferline").setup({
  options = {
    mode = "buffers",
    separator_style = "thin",
    show_close_icon = false,
    close_command = "bdelete %d",
    right_mouse_command = "bdelete %d",

    offsets = {
      {
        filetype = "NvimTree",
        text = "Archivos",
        text_align = "left",
        separator = true,
      },
    },
  },
})

-- navegar entre archivos abiertos
vim.keymap.set("n", "<A-h>", "<cmd>BufferLineCyclePrev<CR>")
vim.keymap.set("n", "<A-l>", "<cmd>BufferLineCycleNext<CR>")
-- navegar entre vntanas
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-l>", "<C-w>l")
-- abrir y cerrar el explorador
vim.keymap.set("n", "<C-n>", "<cmd>NvimTreeToggle<CR>")
--abrir terminal
vim.keymap.set("n", "<A-t>", "<cmd>botright 12new | terminal<CR>")
-- modo normal desde la terminal
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>")
-- navegar verticalmente entre espacios
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")