{
  imports = [
    ./apps/obs.nix
    ./apps/steam.nix

    ./desktop/flatpak.nix
    ./desktop/gnome.nix
    ./desktop/printing.nix
    ./desktop/theme.nix

    ./hardware/firmware.nix
    ./hardware/peripherals.nix
    ./hardware/tablet.nix

    ./system/audio.nix
    ./system/boot.nix
    ./system/eduroam.nix
    ./system/home-manager.nix
    ./system/locale.nix
    ./system/nix.nix
    ./system/packages.nix
    ./system/users.nix
    ./system/windows.nix
  ];
}
