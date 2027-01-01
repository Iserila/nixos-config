{ pkgs, unstable, ... }:
{
  programs.zed-editor = {
    enable = true;
    package = unstable.zed-editor;

    extensions = [
      # Languages
      "astro"
      "nix"
      "quadlet" # Podman Quadlet files
      "sql"
      "toml"
      "jinja2"
      "git-firefly"
      # Looks
      "material-icon-theme"
    ];

    extraPackages = with pkgs; [
      nil
      nixd
      ruff
      basedpyright
    ];

    userSettings = {
      base_keymap = "VSCode";
      icon_theme = "Material Icon Theme";
      cli_default_open_behavior = "new_window";

      # AI
      disable_ai = true;
      agent.button = false;

      telemetry = {
        diagnostics = false;
        metrics = false;
      };

      # Decluttering
      title_bar = {
        show_onboarding_banner = false;
        show_sign_in = false;
        show_user_picture = false;
      };
      toolbar = {
        quick_actions = false;
        selections_menu = false;
        agent_review = false;
      };
      tab_bar.show_nav_history_buttons = false;
      collaboration_panel.button = false;
      debugger.button = false;
      outline_panel.button = false;

      project_panel.hide_root = true;
      git_panel.tree_view = true;
      diff_view_style = "unified";
    };

    userKeymaps = [
      {
        context = "Workspace";
        bindings = {
          "ctrl-b" = "workspace::ToggleRightDock";
          "ctrl-alt-b" = "workspace::ToggleLeftDock";
        };
      }
      {
        context = "Terminal";
        bindings = {
          "shift-enter" = [
            "terminal::SendText"
            # NOTE(Ben): Esc + Enter = Alt + Enter = Esc + CR.., what
            (builtins.fromJSON ''"\u001b\r"'')
          ];
        };
      }
    ];
  };
}
