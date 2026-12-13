{config,pkgs, ... }:
 {
 #Sway
  programs.sway = {
  enable = true;
  wrapperFeatures.gtk = true;
  };
  #Greeter
  services.greetd ={
    enable = true;
    settings = {
     default_session = {
       command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd sway";
       user = "greeter";
      };
    };
  };
  #Envirment variable
 environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";

    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "qt6ct";

    XDG_CURRENT_DESKTOP = "sway";
    XDG_SESSION_DESKTOP = "sway";
    XDG_SESSION_TYPE = "wayland";

    _JAVA_AWT_WM_NONREPARENTING = "1";

    XCURSOR_THEME = "Bibata-Modern-Ice";
    XCURSOR_SIZE = "24";
    SWAY_UNSUPPORTED_GPU = "true";
    WLR_RENDERER= "vulkan";
  };
  #sway Sherescreen
xdg.portal = {
  enable = true;

  wlr = {
    enable = true;
    settings = {
      screencast = {
        max_fps = 60;
        chooser_type = "dmenu";
        chooser_cmd = "${pkgs.rofi}/bin/rofi -dmenu -p \"share> \"";
        exec_before = "${pkgs.swaynotificationcenter}/bin/swaync-client -dnd-on";
        exec_after = "${pkgs.swaynotificationcenter}/bin/swaync-client -dnd-off";
      };
    };
  };
};
systemd = {
  user.services.polkit-gnome-authentication-agent-1 = {
    description = "polkit-gnome-authentication-agent-1";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
  };
};
# gpu screen recorder
  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true; # For overlay
  };

  environment.systemPackages = with pkgs; [ 
    gpu-screen-recorder-gtk # For 'deprecated' GTK interface
  ];
programs.sway.extraPackages = with pkgs; [
    adwaita-icon-theme # mouse cursor and icons
    gnome-themes-extra # dark adwaita theme

  ];

  #fonts
  fonts.packages = with pkgs; [
  nerd-fonts.jetbrains-mono
  vazirmatn
];
}
