{ ... }:
{
  users.users.iserila = {
    isNormalUser = true;
    description = "Iserila";
    extraGroups = [
      "networkmanager"
      "wheel"
      "dialout"
    ];
  };
}
