{
  config,
  lib,
  pkgs,
  ...
}:

{
  services.nginx = {
    enable = true;
    virtualHosts."192.168.2.37" = {
      root = "/var/www";
      locations."/" = {
        index = "autoinstall.yaml";
      };
    };
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      80
      443
    ];
  };
}
