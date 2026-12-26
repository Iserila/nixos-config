# Stylix
# Theme list: $(nix build --no-link --print-out-paths nixpkgs#base16-schemes)/share/themes
# Preview: https://tinted-theming.github.io
{ inputs, pkgs, ... }:
{
  imports = [ inputs.stylix.nixosModules.stylix ];

  stylix = {
    enable = true;
    polarity = "dark";
    base16Scheme = "${pkgs.base16-schemes}/share/themes/rose-pine.yaml";
    image = ../../wallpapers/moon-in-sky-rose-pine.jpg;

    # Prevent rebuilding gtk apps from rebuilding from source every damn time
    overlays.enable = false;

    fonts = {
      # Same as GNOME's defaults
      sansSerif = {
        package = pkgs.adwaita-fonts;
        name = "Adwaita Sans";
      };
      serif = {
        package = pkgs.adwaita-fonts;
        name = "Adwaita Sans";
      };
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      # Stylix defaults to 12 while GNOME uses 11
      sizes = {
        applications = 11;
        desktop = 11;
      };
    };
  };
}
