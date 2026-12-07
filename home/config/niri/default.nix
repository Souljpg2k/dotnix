{ config, ... }:
let
  niri = "${config.home.homeDirectory}/dotnix/home/config/niri";
in
{
  xdg.configFile = {
    "niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink "${niri}/config.kdl";
    "niri/kdl".source = config.lib.file.mkOutOfStoreSymlink "${niri}/kdl";
  };
}
