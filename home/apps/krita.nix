# Krita owns ~/.config/kritarc and rewrites it constantly.
# The settings below are written into it on every switch.
{
  pkgs,
  lib,
  ...
}:
let
  # Keys in top-level section of kritarc (before any [Group] header)
  settings = {
    tabletPressureCurve = "0,0.188755;0.215817,0.726908;0.710456,1;";
  };

  kwriteconfig = "${pkgs.kdePackages.kconfig}/bin/kwriteconfig6";
in
{
  home.packages = [ pkgs.krita ];

  home.activation.kritaSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] (
    lib.concatStrings (
      lib.mapAttrsToList (key: value: ''
        run ${kwriteconfig} --file kritarc --group '<default>' \
          --key ${lib.escapeShellArg key} ${lib.escapeShellArg value}
      '') settings
    )
  );
}
