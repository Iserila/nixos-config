{ pkgs, inputs, ... }:
{
  home.packages = [
    inputs.dbdelve.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
