{config,... }:

{
  home.file.".config/Kvantum".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/nixos/dotfiles/qt/Kvantum";
}
