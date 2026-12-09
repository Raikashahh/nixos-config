{ config, pkgs, ... }:

{
# home.file.".config/qt5ct".source =
#    config.lib.file.mkOutOfStoreSymlink
#      "${config.home.homeDirectory}/nixos/dotfiles/qt/qt5ct";
  #
  # home.file.".config/qt6ct".source =
  #   config.lib.file.mkOutOfStoreSymlink
  #     "${config.home.homeDirectory}/nixos/dotfiles/qt/qt6ct";

  home.file.".config/Kvantum".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/nixos/dotfiles/qt/Kvantum";
}
