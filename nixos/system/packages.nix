{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    git
    pciutils
    usbutils
  ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };
}
