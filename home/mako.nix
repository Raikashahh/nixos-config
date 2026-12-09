{ config, pkgs, ... }:

{
  services.mako = {
    enable = true;

    settings = {
      # Layout / position
      anchor = "top-right";
      width = 450;
      height = 200;
      margin = "10";
      padding = "15";
      border-size = 2;
      border-radius = 10;
      layer = "overlay";

      # Behavior
      default-timeout = 5000;
      ignore-timeout = false;
      max-visible = 5;
      sort = "-time";

      # Font
      font = "JetBrainsMono Nerd Font 12";

      # Colors
      background-color = "#1e1e2e";
      text-color = "#cdd6f4";
      border-color = "#89b4fa";
      progress-color = "over #313244";

      # Per-urgency overrides
      "urgency=low" = {
        border-color = "#282839";
      };

      "urgency=high" = {
        border-color = "#fab387";
        default-timeout = 0; # stay until dismissed
      };
    };
  };

  # Ensure notify-send / libnotify-based apps work
  home.packages = [ pkgs.libnotify ];
}
