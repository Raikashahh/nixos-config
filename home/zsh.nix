{ ... }:
{
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    initContent = ''
      fastfetch
    '';
    oh-my-zsh = {
      enable = true;
      theme = "evan";
      plugins = [
        "git"
        "sudo"
        "fzf"
      ];
    };
  };
}
