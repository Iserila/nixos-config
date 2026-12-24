# eduroam-fix: makes the geteduroam (Flatpak) connection connect.
#
# geteduroam saves the eduroam certificates inside its Flatpak data dir in
# $HOME and points the NetworkManager connection at them. On NixOS,
# wpa_supplicant runs as its own `wpa_supplicant` user, which can't read
# files in your home dir, so authentication fails.
#
# This script copies the certs to /etc/wpa_supplicant/eduroam, owned by
# wpa_supplicant, and repoints the connection there.
#
# Usage: run `eduroam-fix` once after setting up (or renewing) eduroam
# in the geteduroam app.
{ pkgs, ... }:
{
  environment.systemPackages = [
    (pkgs.writeShellApplication {
      name = "eduroam-fix";
      runtimeInputs = with pkgs; [
        coreutils
        networkmanager
      ];
      text = ''
        src="$HOME/.var/app/app.eduroam.geteduroam/data/geteduroam"
        dst=/etc/wpa_supplicant/eduroam

        sudo install -d -m 755 "$dst"
        sudo install -o wpa_supplicant -g wpa_supplicant -m 400 \
          "$src/ca-cert.pem" "$src/client-cert.pem" "$src/private-key.pem" "$dst/"
        sudo nmcli connection modify "eduroam (from geteduroam)" \
          802-1x.ca-cert "$dst/ca-cert.pem" \
          802-1x.client-cert "$dst/client-cert.pem" \
          802-1x.private-key "$dst/private-key.pem"
      '';
    })
  ];
}
