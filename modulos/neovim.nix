{ config, pkgs, ... }:

{
  #editor
  home.packages = with pkgs; [
    neovim-unwrapped
  ];

  # explorador de archivos de barras y los iconos
  xdg.dataFile."nvim/site/pack/nyanix/start/nvim-tree".source =
    pkgs.vimPlugins.nvim-tree-lua;

  xdg.dataFile."nvim/site/pack/nyanix/start/nvim-web-devicons".source =
    pkgs.vimPlugins.nvim-web-devicons;

  # configuración personal
  xdg.configFile."nvim/init.lua".source =
    config.lib.file.mkOutOfStoreSymlink
      (toString ../dotfiles/nvim/init.lua);
  # barra de archivos abiertos
  xdg.dataFile."nvim/site/pack/nyanix/start/bufferline".source =
    pkgs.vimPlugins.bufferline-nvim;
}