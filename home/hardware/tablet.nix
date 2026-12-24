# OpenTabletDriver presets
#
# Linked straight to the files in this repo (not copied into the Nix store),
# so saving a preset in the OTD app writes back here and shows up in git.
# Assumes repo lives at ~/nixos-config.
{ config, ... }:
let
  repo = "${config.home.homeDirectory}/nixos-config";
  link = name: {
    "OpenTabletDriver/Presets/${name}".source =
      config.lib.file.mkOutOfStoreSymlink "${repo}/home/hardware/tablet/${name}";
  };
in
{
  xdg.configFile = link "otd-drawing.json" // link "otd-osu.json";
}
