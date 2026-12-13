{ pkgs, ... }: {
  programs.zed-editor = {
    enable = true;
    extensions = [ "nix" "sql" ];
    extraPackages = with pkgs; [ nixd ruff basedpyright ];
  };
}
