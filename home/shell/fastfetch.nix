{ lib, ... }:
{
  # Full version
  programs.fastfetch = {
    enable = true;
    settings = {
      logo.source = "nixos";
      modules = [
        "title" "separator"
        "os" "host" "kernel" "uptime" "packages"
        "shell" "de" "terminal"
        "cpu" "gpu" "memory" "disk"
        "break" "colors"
      ];
    };
  };

  # Smoll for new terminals
  xdg.configFile."fastfetch/small.jsonc".text = builtins.toJSON {
    logo.source = "nixos_small";
    modules = [ "title" "os" "kernel" "uptime" "memory" ];
  };

  programs.bash = {
    enable = true;
    initExtra = lib.mkAfter ''
      fastfetch -c "$HOME/.config/fastfetch/small.jsonc"
    '';
  };
}
