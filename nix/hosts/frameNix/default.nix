{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./vm.nix
    #./nginx.nix
  ];

  networking.hostName = "valleNix";
  networking.hosts = {
    "192.168.58.2" = [
      "auth.test"
      "*.test"
      "argo.test"
      "phpldapadmin.test"
      "phpldapadmin.example"
      "ldap.test"
      "lynx.test"
      "demo.lynx.test"
    ];
  };
}
