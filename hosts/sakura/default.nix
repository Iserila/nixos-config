{
  imports = [
    ./hardware-configuration.nix
    ./nvidia.nix
    ../../nixos
  ];

  networking.hostName = "sakura";
  networking.networkmanager.enable = true;

  zramSwap.enable = true;

  # Version of the first install
  # DO NOT CHANGE UNDER ANY CIRCUMSTANCE
  system.stateVersion = "26.11";
}
