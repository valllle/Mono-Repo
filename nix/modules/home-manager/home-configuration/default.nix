{
  userName,
  ...
}:

{
  home = {
    username = "${userName}";
    homeDirectory = "/home/${userName}";
  };

  programs.home-manager = {
    enable = true;
  };

  home.sessionVariables = {
    EDIOR = "emacs";
  };

  home.stateVersion = "26.05";
}
