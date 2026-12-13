{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    envsubst
    delta
    dunst
    bat
    zoxide
    gnumake
    zip
    unzip
    ghostty
    caligula
    tree
    bottom
    openssl
  ];
}
