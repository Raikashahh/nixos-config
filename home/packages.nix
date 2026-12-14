{pkgs, ...}:
 {
 home.packages = with pkgs; [
    ripgrep
    fd
    fzf
    curl
    wget
    unzip
    zip
    tmux
    jq
    lazygit
    luarocks
    uv
    github-cli
    tree-sitter
    unrar
    file
  ];
  }
