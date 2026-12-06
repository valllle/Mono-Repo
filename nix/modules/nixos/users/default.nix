{
  pkgs,
  userName,
  inputs,
  lib,
  dockerUsage,
  nonProd,
  laptop,
  ...
}:

{
  users.users."${userName}" = {
    isNormalUser = true;
    home = "/home/${userName}";
    extraGroups = [
      "networkmanager"
      "wheel"
    ]
    ++ lib.optionals dockerUsage [
      "docker"
    ];
    shell = pkgs.nushell;
  };

}
