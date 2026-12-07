{
  programs.zed-editor = {
    enable = true;
    userSettings = {
      terminal = {
        copy_on_select = true;
        cursor_shape = "block";
        font_size = 16.0;
        font_family = "DejaVu Sans Mono";
        shell = {
          program = "fish";
        };
      };
      languages = {
        Nix = {
          enable_language_server = true;
          format_on_save = "off";
          soft_wrap = "none";
        };
      };
      cursor_shape = "bar";
      agent_buffer_font_size = 16.0;
      agent_ui_font_size = 16.0;
      ui_font_weight = 400.0;
      format_on_save = "on";
      base_keymap = "VSCode";
      vim_mode = true;
      ui_font_family = "DejaVu Sans";
      buffer_font_family = "DejaVu Sans Mono";
      git_panel = {
        folder_icons = true;
        file_icons = false;
        dock = "right";
      };
      project_panel = {
        dock = "left";
      };
      ui_font_size = 16.0;
      buffer_font_size = 16.0;
      theme = "GitHub Dark";
    };
    extensions = [
      "nix"
      "lua"
      "github-theme"
      "go-snippets"
      "discord-presence"
    ];
  };
}
