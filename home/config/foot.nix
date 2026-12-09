{
  programs.foot = {
    enable = true;
    settings = {
      main = {
        shell = "bash";
        font = "Inconsolata:size=14";
        pad = "30x30";
        selection-target = "clipboard";
      };
      cursor = {
        style = "block";
      };
      colors-dark = {
        alpha = 0.8;
        background = "0c0912";
        foreground = "e6e4ff";
        selection-background = "3b3370";
        selection-foreground = "ffffff";

        regular0 = "2a2550";
        regular1 = "d78cf0";
        regular2 = "7fd4ff";
        regular3 = "b59cff";
        regular4 = "79c1ff";
        regular5 = "a78bfa";
        regular6 = "94acff";
        regular7 = "e6e4ff";

        bright0 = "5d5690";
        bright1 = "e6a8ff";
        bright2 = "a6e3ff";
        bright3 = "d2c2ff";
        bright4 = "94acff";
        bright5 = "c4aeff";
        bright6 = "b8c8ff";
        bright7 = "ffffff";
      };
    };
  };
}
