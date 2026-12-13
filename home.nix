{ pkgs, ... }: {
  imports = [ 
    ./home/browser/librewolf.nix
    ./home/dev/zed.nix
    ./home/dev/git.nix
    ./home/gnome.nix
  ];
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    ripgrep fd eza bat nerd-fonts.jetbrains-mono
  ];
}
