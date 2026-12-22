{ pkgs, ... }: {
  home.packages = with pkgs; [
    anki
    fractal
    krita
    osu-lazer-bin
    pika-backup
    prismlauncher
    thunderbird
  ];
}
