{ pkgs, ... }:
{
  # Logitech G305
  hardware.logitech.wireless.enable = true;
  programs.solaar.enable = true;

  # SteelSeries Arctis Nova 7
  services.udev.packages = [ pkgs.headsetcontrol ];
  environment.systemPackages = [ pkgs.headsetcontrol ];
}
