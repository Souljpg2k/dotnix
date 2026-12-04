{
  programs.helix = {
    enable = true;
    settings = {
      theme = "default_transparent";
      editor = {
        line-number = "relative";
        indent-heuristic = "hybrid";
        mouse = true;
        scrolloff = 5;
        cursorline = true;
        cursorcolumn = false;
        continue-comments = false;
        auto-pairs = true;
        auto-completion = true;
        auto-format = true;
        idle-timeout = 250;
        true-color = false;
        text-width = 80;
        end-of-line-diagnostics = "disable";
        indent-guides.render = true;
        middle-click-paste = true;
        clipboard-provider = "wayland";
        cursor-shape = {
          insert = "block";
          normal = "block";
          select = "block";
        };
        statusline = {
          left = [
            "mode"
            "spinner"
            "file-name"
          ];
          right = [
            "diagnostics"
            "selections"
            "position"
            "file-encoding"
            "file-line-ending"
            "file-type"
          ];
          separator = "│";
          mode.normal = "NORMAL";
          mode.insert = "INSERT";
          mode.select = "SELECT";
        };
      };
    };
    themes = {
      default_transparent = {
        "inherits" = "default";
        "ui.background" = { };
      };
    };
    languages.language = [
      {
        name = "nix";
        auto-format = true;
        formatter = {
          command = "nixfmt";
        };
      }
      {
        name = "python";
        auto-format = true;
        language-servers = [
          "basedpyright"
          "ruff"
        ];
        formatter = {
          command = "ruff";
          args = [
            "format"
            "--line-length"
            "88"
            "-"
          ];
        };
      }
    ];
  };
}
