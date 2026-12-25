{ pkgs, ... }:
let
  extensions =
    with pkgs.gnomeExtensions;
    [
      appindicator
      blur-my-shell
      clipboard-indicator
      headsetcontrol
      user-themes # Needed for Stylix's shell theme
    ]
    ++ [
      (pkgs.callPackage ./extensions/restart-to-windows { })
    ];
  wallpaper = "file://${../../wallpapers/moon-in-sky.png}";
in
{
  home.packages = extensions;

  # Expose folder to GNOME settings
  xdg.dataFile."backgrounds" = {
    source = ../../wallpapers;
    recursive = true;
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      accent-color = "pink";
      enable-hot-corners = false;
      show-battery-percentage = true;
    };

    "org/gnome/desktop/peripherals/mouse" = {
      speed = -0.5;
    };

    "org/gnome/desktop/screensaver" = {
      picture-uri = wallpaper;
      picture-options = "zoom";
    };

    "org/gnome/settings-daemon/plugins/power" = {
      sleep-inactive-battery-type = "suspend";
      sleep-inactive-battery-timeout = 900;
      sleep-inactive-ac-type = "nothing";
    };

    "org/gnome/desktop/wm/keybindings" = {
      switch-windows = [ "<Alt>Tab" ];
      switch-windows-backward = [ "<Shift><Alt>Tab" ];
      switch-applications = [ "<Super>Tab" ];
      switch-applications-backward = [ "<Shift><Super>Tab" ];
    };

    "org/gnome/shell" = {
      disable-user-extensions = false;
      enabled-extensions = map (e: e.extensionUuid) extensions;
      always-show-log-out = true;
    };

    # Defaults to /usr/local/bin/headsetcontrol, which doesn't exist on NixOS
    "org/gnome/shell/extensions/HeadsetControl" = {
      headsetcontrol-executable = "${pkgs.headsetcontrol}/bin/headsetcontrol";
      # Only the tile in the quick settings menu, no icon in the top bar
      show-systemindicator = false;
    };
  };
}
