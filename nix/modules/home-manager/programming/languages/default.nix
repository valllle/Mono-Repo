{
  pkgs,
  ...
}:

{
  imports = [
    ./go.nix
    ./javascript.nix
    ./opentofu.nix
    ./python.nix
    ./yaml.nix
  ];

  home.packages = with pkgs; [
    # misc
    libxml2
    stylelint
    html-tidy

    # nix
    nixfmt

    # shell
    shfmt
    shellcheck
    bats
  ];
}
