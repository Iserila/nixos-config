{ pkgs, ... }: {
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    ripgrep fd eza bat nerd-fonts.jetbrains-mono
  ];

}
