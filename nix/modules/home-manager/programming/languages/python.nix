{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    # ansible
    ansible

    # python
    python314
    black
    isort
    pipenv
    python314Packages.nose2
    python314Packages.pyflakes
    python314Packages.pytest
    python314Packages.cmake
  ];
}
