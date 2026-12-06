{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    gopls
    gomodifytags
    gotests
    gore
  ];
}
