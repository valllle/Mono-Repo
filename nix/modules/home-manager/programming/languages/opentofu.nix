{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    terraform
    opentofu
    tofu-ls
  ];
}
