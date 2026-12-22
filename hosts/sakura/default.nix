{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./nvidia.nix

    ../../nixos/boot.nix
    ../../nixos/nix.nix
    ../../nixos/locale.nix
    ../../nixos/audio.nix
    ../../nixos/users.nix
    ../../nixos/packages.nix
    ../../nixos/desktop/gnome.nix
    ../../nixos/desktop/printing.nix
    ../../nixos/desktop/flatpak.nix
    ../../nixos/gaming/steam.nix
    ../../nixos/hardware/tablet.nix
    ../../nixos/school/eduroam.nix
  ];

  networking.hostName = "sakura";
  networking.networkmanager.enable = true;

  zramSwap.enable = true;

  # Version of the first install
  # DO NOT CHANGE UNDER ANY CIRCUMSTANCE
  system.stateVersion = "26.11";
}
