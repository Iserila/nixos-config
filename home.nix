{ pkgs, ... }: {
  imports = [ ./home/browser/librewolf.nix ./home/zed.nix ];
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    ripgrep fd eza bat nerd-fonts.jetbrains-mono
  ];
}
