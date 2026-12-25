# ~/.config/mimeapps.list
let
  browser = "librewolf.desktop";
  mail = "thunderbird.desktop";
in
{
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = browser;
      "application/xhtml+xml" = browser;
      "x-scheme-handler/http" = browser;
      "x-scheme-handler/https" = browser;

      "x-scheme-handler/mailto" = mail;
      "x-scheme-handler/mid" = mail;
      "message/rfc822" = mail;

      "x-scheme-handler/discord" = "vesktop.desktop";
      # For login links
      "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
    };
  };
}
