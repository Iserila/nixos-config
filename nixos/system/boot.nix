# systemd-boot & Lanzaboote
#
# Keys location: /var/lib/sbctl (generated automatically on first switch).
# Check signatures : `sudo sbctl verify`
# Check status: `bootctl status`.
#
# Enrolling the keys into the firmware is a one-time manual step: put Secure
# Boot in Setup Mode in the BIOS, then
#   sudo sbctl enroll-keys --microsoft --firmware-builtin
# Microsoft's keys keep Windows and the GPU's firmware (option ROM) booting.
{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [ inputs.lanzaboote.nixosModules.lanzaboote ];

  # Lanzaboote replaces NixOS's own systemd-boot module
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    autoGenerateKeys.enable = true;
    configurationLimit = 10;
  };
  boot.loader.efi.canTouchEfiVariables = true;

  # For debugging and managing Secure Boot keys
  environment.systemPackages = [ pkgs.sbctl ];
}
