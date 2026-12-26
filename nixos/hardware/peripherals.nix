{ pkgs, ... }:
{
  # Logitech G305
  hardware.logitech.wireless.enable = true;
  programs.solaar.enable = true;

  # SteelSeries Arctis Nova 7
  environment.systemPackages = [ pkgs.headsetcontrol ];

  # Device access without root
  services.udev.packages = with pkgs; [
    headsetcontrol
    trezor-udev-rules
  ];
}
