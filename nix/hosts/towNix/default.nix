{
  config,
  lib,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  programs.steam.enable = true;

  networking.hostName = "towNix";
}
