{ pkgs, ... }:
let
  extensions = with pkgs.gnomeExtensions; [
    appindicator
    blur-my-shell
    clipboard-indicator
  ];
in
{
  home.packages = extensions;

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      accent-color = "pink";
    };

    "org/gnome/shell" = {
      disable-user-extensions = false;
      enabled-extensions = map (e: e.extensionUuid) extensions;
    };
  };
}
