{ pkgs, unstable, ... }: {
  home.packages = with pkgs; [
    anki
    bitwarden-desktop
    fractal
    obsidian
    pika-backup
    prismlauncher
    proton-vpn
    thunderbird
    trezor-suite
    # Online play rejects outdated clients
    unstable.osu-lazer-bin
  ];
}
