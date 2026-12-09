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

    lua
    nodejs

    nixd
    nil
    nixfmt
    statix
    lua-language-server
    gopls

    opencode
    codex
  ];
}
