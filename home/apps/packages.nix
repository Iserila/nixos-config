{ pkgs, ... }: {
  home.packages = with pkgs; [
    anki
    fractal
    obsidian
    osu-lazer-bin
    pika-backup
    prismlauncher
    thunderbird
  ];
}
