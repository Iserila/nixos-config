{ pkgs, inputs, ... }:
let
  addons = inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.librewolf = {
    enable = true;
    settings = {
      "privacy.clearOnShutdown.history" = false;
      "privacy.clearOnShutdown.cookies" = false;
      "browser.toolbars.bookmarks.visibility" = "never";
      "devtools.toolbox.host" = "right";
      "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
      "extensions.autoDisableScopes" = 0; # Load add-ons in profile folder without prompt but keep others blocked
    };

    policies.ExtensionSettings = {
      "{57e8684d-5ae8-47d6-93c9-f870ef0e40a3}" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/volume-control-boost-volume/latest.xpi";
        installation_mode = "normal_installed";
        default_area = "navbar";
      };
    };

    profiles.default = {
      id = 0;
      extensions.packages = with addons; [
        bitwarden
        sidebery
        darkreader
      ];
      userChrome = ''
        * { border-radius: 0 !important; }
        :root:has(#sidebar-box[sidebarcommand*="3c078156-979c-498b-8990-85f7987dd929"]) {
          #TabsToolbar { visibility: collapse !important; }
          #sidebar-panel-header, #sidebar-header, #sidebar-main, #sidebar-splitter {
            display: none !important;
          }
          #sidebar-box { padding: 0 !important; }
          #tabbrowser-tabbox { margin: 0 !important; }
        }
      '';
    };
  };
}
