{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
{

  imports = [
    inputs.nixosModules.comin
  ];
  services.comin = {
    enable = true;
    remotes = [
      {
        name = "origin";
        url = "https://github.com/valllle/nixosdotfiles.git";
        branches.main.name = "main";
      }
    ];
  };
}
