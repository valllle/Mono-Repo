{ inputs, pkgs, ... }:

{
  imports = [
    ./noctalia.nix
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.meslo-lg
  ];

  programs.dconf.enable = true;

  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk
    ];

    config.common.default = [
      "hyprland"
      "gtk"
    ];
  };

  services.xserver.enable = true;
}
