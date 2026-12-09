{pkgs, ...}:
 {
 home.packages = with pkgs; [
    fastfetch
    ripgrep
    fd
    fzf
    git
    curl
    wget
    btop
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
