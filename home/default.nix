{
  imports = [
    ./apps/packages.nix
    ./apps/krita.nix
    ./apps/librewolf.nix
    ./apps/sonora.nix
    ./apps/vesktop.nix

    ./desktop/console.nix
    ./desktop/default-apps.nix
    ./desktop/gnome.nix
    ./desktop/theme.nix

    ./dev/claude-code.nix
    ./dev/dbdelve.nix
    ./dev/direnv.nix
    ./dev/git.nix
    ./dev/zed.nix

    ./hardware/tablet

    ./shell/bash.nix
    ./shell/cli.nix
    ./shell/fastfetch.nix
  ];

  home.stateVersion = "26.11";
}
