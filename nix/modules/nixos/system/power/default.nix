{ pkgs, ... }:

{
  services = {
    power-profiles-daemon.enable = true;
    upower = {
      enable = true;
      percentageLow = 20;
      percentageCritical = 5;
      percentageAction = 3;
      criticalPowerAction = "PowerOff";
    };
  };
  environment.systemPackages = with pkgs; [
    powertop
  ];
}
