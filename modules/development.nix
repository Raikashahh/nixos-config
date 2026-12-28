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
    nil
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
