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
    luarocks
    uv
    github-cli
    tree-sitter
    unrar
    file
  ];
  }
