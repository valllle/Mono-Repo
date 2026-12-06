{
  config,
  pkgs,
  ...
}:

{
  programs = {
    ghostty = {
      enable = true;
    };
  };
  xdg.configFile.".config/ghostty/config".text = ''
    shell-integration = none
    shell = "${pkgs.nushell}/bin/nu"
  '';
}
