{ pkgs, ... }:
{
  environment.systemPackages = [
    (pkgs.writeShellApplication {
      name = "eduroam-fix";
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
