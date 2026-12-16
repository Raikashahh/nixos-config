{ pkgs, ... }:

{
  home.packages = [
    pkgs.fastfetch
  ];

  xdg.configFile."fastfetch/config.jsonc".text = ''
        {
      "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/master/doc/json_schema.json",
      "modules": [
        "title",
        "separator",
        "os",
        "host",
        "kernel",
        "uptime",
        "packages",
        "shell",
        "editor",
        "display",
        "de",
        "wm",
        "wmtheme",
        "theme",
        "icons",
        "font",
        "cursor",
        "terminal",
        "terminalfont",
        "cpu",
        "gpu",
        "memory",
        "swap",
        "disk",
        "datetime",
        "locale",
        "break",
        "colors"
      ]
    } '';

}
