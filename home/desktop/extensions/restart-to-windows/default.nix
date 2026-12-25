# NOTE(Ben): After a GNOME upgrade, add the new version to "shell-version" in metadata.json.
{ runCommand }:
let
  uuid = "restart-to-windows@nixos-config";
in
runCommand "gnome-shell-extension-restart-to-windows"
  {
    passthru.extensionUuid = uuid;
  }
  ''
    dir=$out/share/gnome-shell/extensions/${uuid}
    mkdir -p $dir
    cp ${./metadata.json} $dir/metadata.json
    cp ${./extension.js} $dir/extension.js
  ''
