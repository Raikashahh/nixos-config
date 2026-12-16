{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [

    vim
    xdg-user-dirs
    wl-clipboard
    cliphist
    ntfs3g
    wlroots
    localsend
    _7zz
    libsForQt5.qt5ct
    kdePackages.qt6ct
    nwg-look
    libsForQt5.qtstyleplugin-kvantum
    qt6Packages.qtstyleplugin-kvantum
    tokyonight-gtk-theme
    bibata-cursors
    seahorse
    libsecret
    ffmpeg
    poppler
    resvg
    imagemagick
    grim
    slurp
    gtk3
    libxcursor
    wireguard-tools
    trash-cli
    wl-gammactl
    libXrender
    qpwgraph
    spotify
    sbctl
  ];
  ##-NixOS-Managed Programs-
  programs = {
    firefox.enable = true;
    zsh.enable = true;
    virt-manager.enable = true;
    thunar.enable = true;
    xfconf.enable = true;
  };
  services = {
    gvfs.enable = true;
    tumbler.enable = true;
  };
  virtualisation.libvirtd.enable = true;
  hardware.opentabletdriver.enable = true;
  # ── Applications Requiring Configuration ──
}
