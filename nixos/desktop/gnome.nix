{ pkgs, ... }:
{
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Default GNOME apps I don't want
  environment.gnome.excludePackages = with pkgs; [
    epiphany # GNOME Web
    gnome-tour
  ];
}
