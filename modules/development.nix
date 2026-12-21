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
    arduino-cli

    lua
    nodejs

    nixd
    nixfmt
    statix
    lua-language-server
    gopls
    ruff
    arduino-language-server

    opencode
    codex

    lazygit
  ];
}
