{
  userName,
  ...
}:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  services.displayManager.regreet.enable = true;
  services.greetd = {
    enable = true;
    settings = {
      initial_session = {
        user = userName;
        command = "start-hyprland";
      };
    };
  };

  programs = {
    bash = {
      interactiveShellInit = ''
        if [ -z $DISPLAY ] && [ "$(tty)" = "/dev/tty1" ]; then
           WLR_NO_HARDWARE_CURSORS=1 Hyprland
        fi
      '';
    };
  };

}
