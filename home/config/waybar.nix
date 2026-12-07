let
  bar = {
    logo = " ";
    height = 30;
    my = 3;
    mx = 10;
    radius = "18px";
    colBg = "rgba(28, 28, 30, 0.9)";
    colFg = "rgba(255, 255, 255, 1)";
    colPrimary = "rgba(127, 212, 255, 1)";
    fontFamily = "Inter Display";
    fontSize = "16px";
  };
  modules = {
    mx = "1rem";
  };
in
{
  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = bar.height;
        margin-top = bar.my;
        margin-left = bar.mx;
        margin-right = bar.mx;
        modules-left = [
          "custom/logo"
          "hyprland/workspaces"
          "niri/workspaces"
          "hyprland/window"
          "niri/window"
        ];
        modules-right = [
          "pulseaudio"
          "cpu"
          "memory"
          "clock"
          "hyprland/language"
          "niri/language"
          "network"
        ];
        "custom/logo" = {
          format = bar.logo;
          tooltip = false;
          on-click = "rofi -show drun";
          on-click-right = "rofi -show run";
        };
        "hyprland/workspaces" = {
          format = "{}";
          on-scroll-up = "hyprctl dispatch 'hl.dsp.focus({ workspace = \"e-1\" })'";
          on-scroll-down = "hyprctl dispatch 'hl.dsp.focus({ workspace = \"e+1\" })'";
          persistent-workspaces = {
            "*" = 4;
          };
        };
        "niri/workspaces" = {
          format = "{}";
        };
        "hyprland/window" = {
          format = "{class}";
          max-length = 20;
          icon = true;
          icon-size = 16;
          rewrite = {
            "^$" = "Desktop";
          };
        };
        "niri/window" = {
          format = "{app_id}";
          icon = true;
          icon-size = 16;
        };
        "hyprland/language" = {
          format = "{}";
          format-en = "US";
          format-th = "TH";
          on-click = "hyprctl switchxkblayout all next";
        };
        "niri/language" = {
          format = "{}";
          format-en = "US";
          format-th = "TH";
          on-click = "niri msg action switch-layout next";
        };
        "pulseaudio" = {
          format = "󰎇   {volume}";
          format-muted = "󰎊   {volume}";
          on-click-right = "pwvucontrol";
          scroll-step = 2;
          tooltip = false;
          on-click = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        };
        "cpu" = {
          interval = 30;
          format = "󰻠   {usage}";
          on-click = "foot btop";
        };
        "memory" = {
          interval = 30;
          format = "󰍛   {percentage}";
          on-click = "foot btop";
        };
        "clock" = {
          format = "{:%a, %d/%m  %H:%M}";
          tooltip-format = "{:%Y %B %A}";
        };
        "network" = {
          tooltip = false;
          on-click = "foot nmtui";
          format = "{icon}";
          format-wifi = "{icon}";
          format-disconnected = "{icon}";
          format-disabled = "{icon}";
          format-icons = {
            wifi = [
              "󰤟 "
              "󰤢 "
              "󰤥 "
              "󰤨 "
            ];
            disconnected = "󰤭 ";
            disabled = "󰤭 ";
          };
        };
      };
    };
    style = ''
      * {
        border: none;
        background: transparent;
        font-family: ${bar.fontFamily};
        font-feature-settings: "tnum";
        font-size: ${bar.fontSize};
      }
      window#waybar {
        border-radius: ${bar.radius};
        background: ${bar.colBg};
        color: ${bar.colFg};
      }
      tooltip {
        background-color: ${bar.colBg};
        border-radius: ${bar.radius};
      }
      .modules-left {
        margin-left: ${modules.mx};
      }
      .modules-right {
        margin-right: ${modules.mx};
      }
      #custom-logo {
        margin-right: 0.2rem;
      }
      #workspaces {
        margin-right: 0.5rem;
      }
      #workspaces button {
        font-weight: 400;
        margin-right: 0.2rem;
        padding: 0.2rem;
      }
      #workspaces button.active {
        font-weight: 700;
        color: ${bar.colPrimary};
      }
      #workspaces button.empty {
        opacity: 0.5;
      }
      #pulseaudio, #cpu, #memory {
        min-width: 40px;
      }
      #pulseaudio.muted {
        opacity: 0.5;
      }
      #pulseaudio, #cpu {
        margin-right: 1rem;
      }
      #clock {
        min-width: 130px;
        margin-left: 1rem;
      }
      #language {
        min-width: 30px;
      }
      #network, #language {
        margin-left: 0.5rem;
      }
    '';
  };
}
