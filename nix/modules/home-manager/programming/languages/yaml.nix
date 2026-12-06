{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    yamllint
    yaml-language-server
    yq-go
  ];
}
