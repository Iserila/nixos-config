{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Hardlink identical files in the store, weekly
  nix.optimise.automatic = true;

  # nicer rebuilds (`nh os switch`) and garbage collection
  programs.nh = {
    enable = true;
    flake = "/home/iserila/nixos-config";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep-since 14d --keep 3";
    };
  };

  nixpkgs.config.allowUnfree = true;

  # Run unpatched dynamically linked binaries
  programs.nix-ld.enable = true;
}
