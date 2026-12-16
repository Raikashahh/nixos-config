{ config, pkgs, ... }:
{
  programs = {
    appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run.override {
        extraPkgs = pkgs: [
          pkgs.icu
          pkgs.libxcrypt-legacy
          pkgs.vulkan-loader
          pkgs.udev
          pkgs.alsa-lib
          pkgs.sdl3
          pkgs.libglvnd
          pkgs.numactl
          pkgs.libxi
          pkgs.lttng-ust
          pkgs.SDL2

        ];
      };
    };

    nix-ld = {
      enable = true;
      libraries =
        (pkgs.steam-run.args.multiPkgs pkgs)
        ++ (with pkgs; [
          stdenv.cc.cc
          libgcc
          glib
          zlib
          openssl
          curl
          libssh2
          nghttp2
          bzip2
          xz
          zstd
          icu
          libunistring
          libidn2
          fontconfig
          freetype
          libX11
          libXext
          libXi
          libXrender
          libXtst
          libXrandr
          libXcursor
          libXfixes
          libXdamage
          libXcomposite
          libXinerama
          libXScrnSaver
          libxcb
          libICE
          libSM
          wayland
          libxkbcommon
          libGL
          alsa-lib
          gtk3
          gtk4
          pango
          cairo
          gdk-pixbuf
          atk
          at-spi2-atk
          at-spi2-core
          dbus
          expat
          libffi
          sqlite
          libevent
          nspr
          nss
          lcms2
          libpciaccess
          libxslt
          pciutils
          libxml2_13
          libxcb-wm
          libxcb-image
          libxcb-keysyms
          libxcb-render-util
        ]);
    };
  };
}
