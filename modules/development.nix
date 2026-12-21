{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    rustup
    python3
    go

    cmake
    clang
    clang-tools
    gcc
    gnumake
    pkg-config
    arduino-ide

    lua
    nodejs

    nixd
    nixfmt
    statix
    lua-language-server
    gopls
    ruff

    opencode
    codex

    lazygit
  ];
}
