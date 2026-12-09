{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [

    vim
    xdg-user-dirs
    wl-clipboard
    cliphist
    ntfs3g
    wlroots
    vazirmatn
    localsend
    _7zz
    obs-studio
    libsForQt5.qt5ct
    kdePackages.qt6ct
    nwg-look
    libsForQt5.qtstyleplugin-kvantum
    qt6Packages.qtstyleplugin-kvantum
    tokyonight-gtk-theme
    seahorse
    libsecret
    ffmpeg
    poppler
    resvg
    imagemagick
    luaPackages.fzf-lua
    grim
    slurp
    gtk3
    libxcursor
    dnsmasq
    wireguard-tools
    trash-cli
    wl-gammactl
    libXrender
    libinput
  ];
  ##-NixOS-Managed Programs-
  programs.firefox.enable = true;
  programs.zsh.enable = true;
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  programs.thunar.enable = true;
  programs.xfconf.enable = true;
  services.gvfs.enable = true;
  services.tumbler.enable = true;
  hardware.opentabletdriver.enable = true;
  # ── Applications Requiring Configuration ──
  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

}
