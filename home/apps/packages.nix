{ pkgs, ... }: {
  home.packages = with pkgs; [
    anki
    fractal
    krita
    obsidian
    osu-lazer-bin
    pika-backup
    prismlauncher
    thunderbird
  ];
}
