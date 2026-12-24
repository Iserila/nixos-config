{ pkgs, ... }: {
  programs.zed-editor = {
    enable = true;
    extensions = [
      "nix"
      "sql"
    ];
    extraPackages = with pkgs; [
      nil
      nixd
      ruff
      basedpyright
    ];
  };
}
