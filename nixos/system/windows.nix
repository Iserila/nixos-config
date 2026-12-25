# Windows dual boot
#
# Copy Windows' boot files from the secondary SSD to the primary one,
# after which systemd-boot detects Windows itself:
# - press `w` in the boot menu to select it
# - or use "Restart to Windows…" in the power menu
#   (home/desktop/extensions/restart-to-windows)
#
# The copied boot manager is signed by Microsoft, so this keeps working with
# Secure Boot on.
{ pkgs, ... }:
let
  windowsEsp = "/dev/disk/by-uuid/68FB-60B1"; # nvme1n1p1
in
{
  systemd.services.sync-windows-bootloader = {
    description = "Copy Windows boot files to the NixOS boot partition";
    wantedBy = [ "multi-user.target" ];
    requires = [ "boot.mount" ];
    after = [ "boot.mount" ];
    path = with pkgs; [
      rsync
      util-linux
    ];
    serviceConfig = {
      Type = "oneshot";
      PrivateMounts = true; # The Windows ESP mount stays inside this service
    };
    script = ''
      if [ ! -e ${windowsEsp} ]; then
        echo "Windows boot partition not found, skipping"
        exit 0
      fi

      src=$(mktemp -d)
      mount -o ro ${windowsEsp} "$src"
      trap 'umount "$src"; rmdir "$src"' EXIT

      if [ ! -f "$src/EFI/Microsoft/Boot/bootmgfw.efi" ]; then
        echo "No Windows boot manager found, skipping"
        exit 0
      fi

      # FAT only stores timestamps to 2 seconds, hence --modify-window
      mkdir -p /boot/EFI/Microsoft
      rsync -rt --modify-window=2 --delete "$src/EFI/Microsoft/" /boot/EFI/Microsoft/
    '';
  };
}
