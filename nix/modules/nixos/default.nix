{
  inputs,
  ...
}:

{
  imports = [
    inputs.home-manager.nixosModules.default
    ./audio
    ./boot
    ./desktop
    ./networking
    ./services
    ./system
    ./users
  ];
}
