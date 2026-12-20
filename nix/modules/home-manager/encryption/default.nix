{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    inputs.sops-nix.homeManagerModules.sops
    ./sops.nix
  ];

  home.packages = (
    with pkgs;
    [
      yubikey-manager
      yubioath-flutter
      sops
      age
      age-plugin-yubikey
      gnupg
      pinentry-curses
    ]
  );
}
