{config,lib,pkgs, ... }: let 
mod="Mod4";
in
{ 
   home.file."Pictures/Wallpaper".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos/dotfiles/Wallpaper";
     
   
  wayland.windowManager.sway = {
    enable = true;
    checkConfig = false;

    # HM's sway module ships default keybindings, modifier, terminal, menu,
    # and a default resize mode (Mod1, foot, dmenu, "resize" mode). Since
    # everything is defined manually in extraConfig below, wipe all of HM's
    # defaults so they don't get merged in and generate duplicate/conflicting
    # bindsym lines or "Overwriting binding" warnings.     
    config = {
      modifier = mod;
      keybindings = lib.attrsets.mergeAttrsList [ 
        (lib.attrsets.mergeAttrsList (map (num: let
          ws = toString num;
	  wsNum = if num == 0 then "10" else ws;
        in {
          "${mod}+${ws}" = "workspace ${wsNum}";
          "${mod}+Shift+${ws}" = "move container to workspace ${wsNum}";
        }) [1 2 3 4 5 6 7 8 9 0]))
       (lib.attrsets.mergeAttrsList
         (lib.attrsets.mapAttrsToList (key: direction: {
            "${mod}+${key}" = "focus ${direction}";
            "${mod}+Shift+${key}" = "move ${direction}";
          }) {
            h = "left";
            j = "down";
            k = "up";
            l = "right";
            Left = "left";
            Right = "right";
            Up = "up";
            Down = "down";
          }))
        {
	"${mod}+e" = "exec thunar";
        "${mod}+b" = "exec firefox";
        "${mod}+q" = "kill";
        "${mod}+c" = "exec cliphist list | rofi -dmenu -display-columns 2 | cliphist decode | wl-copy";
        "ctrl+Shift+m" = "exec wpctl set-mute @DEFAULT_SOURCE@ toggle";
        "${mod}+Shift+s" = "exec slurp | grim -g - - | tee ~/Pictures/ScreenShots/$(date +%s).png | wl-copy";
        "${mod}+Return" = "exec kitty";
        "${mod}+d" = "exec rofi -show drun";
        "${mod}+Shift+c" = "reload";
        "${mod}+Shift+e" = "exec exec swaynag -t warning -m 'You pressed the exit shortcut. Do you really want to exit sway? This will end your Wayland session.' -B 'Yes, exit sway' 'swaymsg exit'";
        "alt+b" = "splith";
	"alt+v" = "splitv";
        "alt+s" = "layout stacking";
        "alt+w"= "layout tabbed";
        "alt+e" = "layout toggle split";
        "${mod}+f" = "fullscreen";
        "${mod}+Shift+space" = "floating toggle";
        "${mod}+space" = "focus mode_toggle";
        "${mod}+a" = "focus parent";
        "${mod}+Shift+minus" = "move scratchpad";
        "${mod}+minus" = "scratchpad show";
        "${mod}+r" = "mode resize";
	"${mod}+n" = "exec makoctl history | rofi -dmenu -display-columns";
       
        }
        ];
       modes={
  			resize = {
    			Escape = "mode default";
    			Return = "mode default";
    			h = "resize shrink width 10 px";
    			j = "resize grow height 10 px";
    			k = "resize shrink height 10 px";
    			l = "resize grow width 10 px";
  				};
			};
      
      startup = lib.mkForce [  
      {command="wl-paste --type text --watch cliphist store";}
      {command="wl-paste --type image --watch cliphist store";}
     ];
    bars = [
     {command = "swaybar_command waybar";}
];

      output = {
        "*" = {
          bg = "${config.home.homeDirectory}/Pictures/Wallpaper/956929.png fill";
	  max_render_time="off";
        };
        "DP-3" = {
          resolution = "1920x1080@165Hz";
	  allow_tearing ="yes";
        };
      };

      input = {
       "*" = {
          accel_profile = "flat";
      
          xkb_layout = "us,ir";
          xkb_options = "grp:alt_shift_toggle";
        };
      };
    floating = {
      modifier = "${mod} normal";
    };
    
    };

    extraConfig = ''
      default_border pixel
      default_floating_border pixel
      for_window [window_role = "pop-up"] floating enable
      for_window [window_role = "bubble"] floating enable
      for_window [window_role = "dialog"] floating enable
      for_window [window_type = "dialog"] floating enable
      for_window [window_role = "task_dialog"] floating enable
      for_window [window_type = "menu"] floating enable
      for_window [app_id = "floating"] floating enable
      for_window [app_id = "floating_update"] floating enable, resize set width 1000px height 600px
      for_window [class = "(?i)pinentry"] floating enable
      for_window [title = "Administrator privileges required"] floating enable
      for_window [title = "About Mozilla Firefox"] floating enable
      for_window [window_role = "About"] floating enable
      for_window [app_id="firefox" title="Library"] floating enable, border pixel 1, sticky enable
      for_window [title = "Firefox - Sharing Indicator"] kill
      for_window [title = "Firefox — Sharing Indicator"] kill
      for_window [class="^(steam$)" title="^(?!Steam$)"] floating enable
      for_window [all] allow_tearing yes

    '';

};
}
