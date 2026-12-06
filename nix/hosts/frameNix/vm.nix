{
  config,
  lib,
  pkgs,
  ...
}:

{
  virtualisation = {
    libvirtd = {
      enable = true;
      qemu = {
        swtpm.enable = true;
      };
    };
    spiceUSBRedirection.enable = true;
  };

  users.groups.libvirtd.members = [ "valle" ];
  users.groups.kvm.members = [ "valle" ];

  environment.systemPackages = with pkgs; [
    gnome-boxes
    swtpm
    dnsmasq
    phodav
  ];
}
