{ pkgs, ... }:
let
  theme = {
    package = pkgs.adw-gtk3;
    name = "adw-gtk3-dark";
  };
  iconTheme = {
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
  };
  font = {
    name = "Inter Display";
    size = 12;
  };
in
{
  home.pointerCursor = {
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  gtk = {
    enable = true;
    inherit theme iconTheme font;
    gtk4 = { inherit theme iconTheme font; };
  };
}
