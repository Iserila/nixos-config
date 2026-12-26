{ pkgs, ... }:
{
  home.packages = with pkgs; [
    bat
    fd
    ripgrep
  ];

  programs.eza = {
    enable = true;
    icons = "auto";
  };

  home.shellAliases = {
    ls = "eza -la";
    lt = "eza -lT --level=2";
    c = "clear";
  };

  # Ctrl-T: insert a file path
  # Alt-C: cd into a directory
  programs.fzf = {
    enable = true;
    historyWidget.command = ""; # Ctrl + R is for atuin
  };

  # Shell history
  programs.atuin = {
    enable = true;
    flags = [ "--disable-up-arrow" ];
  };

  programs.zoxide = {
    enable = true;
    options = [
      "--cmd"
      "cd"
    ];
  };

  programs.starship.enable = true;
}
