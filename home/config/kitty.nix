{
  programs.kitty = {
    enable = true;
    font = {
      name = "Inconsolata";
      size = 14.0;
    };
    shellIntegration.mode = "no-cursor";
    settings = {
      cursor_shape = "block";
      cursor_trail = 1;
      cursor_blink_interval = 0.5;
      confirm_os_window_close = 0;
      copy_on_select = "yes";
      mouse_hide_wait = 1;
      window_padding_width = 21;
      background_opacity = 0.5;
      dynamic_background_opacity = true;
      shell = "fish";

      background = "#0c0912";
      foreground = "#e6e4ff";
      selection_background = "#3b3370";
      selection_foreground = "#ffffff";

      color0 = "#2a2550";
      color1 = "#d78cf0";
      color2 = "#7fd4ff";
      color3 = "#b59cff";
      color4 = "#79c1ff";
      color5 = "#a78bfa";
      color6 = "#94acff";
      color7 = "#e6e4ff";

      color8 = "#5d5690";
      color9 = "#e6a8ff";
      color10 = "#a6e3ff";
      color11 = "#d2c2ff";
      color12 = "#94acff";
      color13 = "#c4aeff";
      color14 = "#b8c8ff";
      color15 = "#ffffff";
    };
  };
}
