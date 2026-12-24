{ pkgs, ... }:
{
  # Lets fontconfig find fonts installed through home.packages
  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}
