{ pkgs, ... }:

{
  home.packages = (
    with pkgs;
    [
      gnupg
      pinentry-curses
      pcsclite
    ]
  );

  programs.gpg = {
    enable = true;
  };

  services.gpg-agent = {
    enable = true;
    enableBashIntegration = true;
    enableNushellIntegration = true;
    enableScDaemon = true;
    pinentry.package = pkgs.pinentry-curses;
    defaultCacheTtl = 1800;
    maxCacheTtl = 7200;
  };
}
