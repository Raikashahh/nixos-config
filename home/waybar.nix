{ config, pkgs, ... }:

{
  programs.waybar = {
    enable = true;

    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 48;
        spacing = 8;

        modules-left = [
          "sway/workspaces"
          "sway/window"
          "sway/mode"
        ];
        modules-center = [ "clock" ];
        modules-right = [
          "wireplumber"
          "wireplumber#microphone"
          "tray"
          "custom/power"
        ];

        "sway/window" = {
          format = "{title}";
          max-length = 60;
          tooltip = true;
        };

        "sway/workspaces" = {
          disable-scroll = false;
          all-outputs = true;
          format = "{name}";
          persistent-workspaces = {
            "1" = [ ];
            "2" = [ ];
            "3" = [ ];
            "4" = [ ];
            "5" = [ ];
          };
        };

        "sway/mode" = {
          format = ''<span style="italic">{}</span>'';
        };

        "wireplumber" = {
          format = "{icon} {volume}%";
          format-muted = "󰝟 muted";
          format-icons = [
            ""
            ""
            ""
          ];
        };

        "wireplumber#microphone" = {
          node-type = "Audio/Source";
          format = " {volume}%";
          format-muted = " muted";
        };
        clock = {
          format = "{:%I:%M %p}";
          format-alt = "{:%Y-%m-%d %I:%M %p}";
          tooltip-format = "{:%Y-%m-%d %I:%M %p}";
        };

        tray = {
          icon-size = 18;
          spacing = 8;
        };

        "custom/power" = {
          format = "⏻";
          tooltip = false;
          menu = "on-click";
          menu-file = "${config.xdg.configHome}/waybar/power_menu.xml";
          menu-actions = {
            shutdown = "systemctl poweroff";
            reboot = "systemctl reboot";
            suspend = "systemctl suspend";
            logout = "swaymsg exit";
          };
        };
      };
    };

    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font";
        font-size: 16px;
        font-weight: bold;
        border: none;
        border-radius: 0;
        min-height: 0;
      }

      window#waybar {
        background: #1e1e2e;
        color: #cdd6f4;
      }

      #workspaces {
        margin: 6px 4px;
        padding: 0 4px;
        background: #313244;
        border-radius: 10px;
      }

      #workspaces button {
        padding: 4px 12px;
        margin: 4px 2px;
        color: #cdd6f4;
        background: transparent;
        border-radius: 8px;
      }

      #workspaces button:hover {
        background: #45475a;
      }

      #workspaces button.focused {
        background: #89b4fa;
        color: #1e1e2e;
      }

      #workspaces button.urgent {
        background: #fab387;
        color: #1e1e2e;
      }

      #clock {
        margin: 6px 4px;
        padding: 4px 16px;
        background: #313244;
        border-radius: 10px;
        color: #cdd6f4;
      }

      #wireplumber,
      #wireplumber.microphone,
      #tray,
      #custom-power {
        margin: 6px 4px;
        padding: 4px 14px;
        background: #313244;
        border-radius: 10px;
        color: #cdd6f4;
      }

      #wireplumber:hover,
      #wireplumber.microphone:hover,
      #custom-power:hover {
        background: #45475a;
      }

      #wireplumber.microphone.muted {
        color: #fab387;
      }

      #wireplumber.muted {
        color: #fab387;
      }

      #custom-power {
        color: #fab387;
        font-size: 18px;
      }

      #tray > .passive {
        -gtk-icon-effect: dim;
      }

      #tray > .needs-attention {
        -gtk-icon-effect: highlight;
        background: #fab387;
      }
    '';
  };

  xdg.configFile."waybar/power_menu.xml".text = ''
    <?xml version="1.0" encoding="UTF-8"?>
    <interface>
      <object class="GtkMenu" id="menu">
        <child>
          <object class="GtkMenuItem" id="logout">
            <property name="label">Log Out</property>
          </object>
        </child>
        <child>
          <object class="GtkMenuItem" id="suspend">
            <property name="label">Suspend</property>
          </object>
        </child>
        <child>
          <object class="GtkMenuItem" id="reboot">
            <property name="label">Reboot</property>
          </object>
        </child>
        <child>
          <object class="GtkMenuItem" id="shutdown">
            <property name="label">Shutdown</property>
          </object>
        </child>
      </object>
    </interface>
  '';

  home.packages = [ pkgs.pavucontrol ];
}
