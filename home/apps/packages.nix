{ pkgs, unstable, ... }: {
  home.packages = with pkgs; [
    anki
    fractal
    obsidian
    pika-backup
    prismlauncher
    thunderbird
    # Online play rejects outdated clients
    unstable.osu-lazer-bin
  ];
}
