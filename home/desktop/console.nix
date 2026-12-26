# GNOME Console
# Stylix has no target for it, so feed it the palette as a custom "livery"
{ config, lib, ... }:
let
  inherit (lib.hm.gvariant) mkDictionaryEntry mkTuple mkVariant;

  colors = config.lib.stylix.colors;
  uuid = "b7b3f0c4-5d0e-4c57-9a55-3f0f4f1c2a6d";

  # a{sv}
  mkVardict = lib.mapAttrsToList (name: value: mkDictionaryEntry [ name (mkVariant value) ]);

  # (ddd), each channel from 0 to 1
  rgb = base: mkTuple (map (c: lib.toInt colors."${base}-rgb-${c}" / 255.0) [ "r" "g" "b" ]);

  palette = mkVardict {
    foreground = rgb "base05";
    background = rgb "base00";
    transparency = 0.0;
    colours = map rgb [
      # Black, red, green, yellow, blue, magenta, cyan, white
      "base00"
      "base08"
      "base0B"
      "base0A"
      "base0D"
      "base0E"
      "base0C"
      "base05"
      # Bright variants
      "base03"
      "base08"
      "base0B"
      "base0A"
      "base0D"
      "base0E"
      "base0C"
      "base06" # Usually base07, but that's a dark grey in Rosé Pine
    ];
  };
in
{
  dconf.settings."org/gnome/Console" = {
    livery = uuid;
    custom-liveries = mkVardict {
      ${uuid} = mkVardict {
        inherit uuid;
        name = "Stylix";
        night = palette;
      };
    };
  };
}
