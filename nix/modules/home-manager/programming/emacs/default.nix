{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./sync.nix
  ];

  programs.emacs = {
    enable = true;
    extraPackages = epkgs: [ epkgs.vterm ];
  };

  services.emacs.enable = true;

  home.packages = (
    with pkgs;
    [
      fzf
      fd
      graphviz
      pandoc
      ispell
      tree-sitter
      dotool
      wl-clipboard
      wtype
      pandoc
      symbola
    ]
  );

  home.file.".config/doom/config.el" = {
    source = ./config.el;
  };
  home.file.".config/doom/init.el" = {
    source = ./init.el;
  };
  home.file.".config/doom/packages.el" = {
    source = ./packages.el;
  };
}
