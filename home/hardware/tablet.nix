# OpenTabletDriver presets
#
# The whole Presets folder is linked straight to ./tablet in this repo (not
# copied into the Nix store), so saving or creating a preset in the OTD app
# writes here and shows up in git. The folder is linked rather than each file
# because OTD replaces preset files on save, which would break per-file links.
# Assumes repo lives at ~/nixos-config.
{ config, ... }:
{
  xdg.configFile."OpenTabletDriver/Presets".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/home/hardware/tablet";
}
