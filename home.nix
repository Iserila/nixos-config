{ pkgs, ... }: {
  imports = [
    # Apps
    ./home/apps.nix
    ./home/browser/librewolf.nix
    # Development
    ./home/dev/zed.nix
    ./home/dev/git.nix
    ./home/dev/claude-code.nix
    ./home/dev/direnv.nix
    ./home/dev/dbdelve.nix
    # Media
    ./home/media/sonora.nix
    # Shell
    ./home/shell/bash.nix
    ./home/shell/fastfetch.nix
    # Social
    ./home/social/vesktop.nix
    # ...Environment?
    ./home/gnome.nix
  ];
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    ripgrep fd eza bat nerd-fonts.jetbrains-mono obsidian
  ];
}
