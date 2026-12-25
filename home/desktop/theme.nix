# Per-app Stylix settings
# System-wide are in nixos/desktop/theme.nix
{
  stylix.targets = {
    librewolf.profileNames = [ "default" ];

    # Don't style Qt apps
    qt.enable = false;
  };
}
