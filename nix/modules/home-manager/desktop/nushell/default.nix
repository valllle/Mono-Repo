{ config, pkgs, ... }:

{
  programs = {
    nushell = {
      loadSessionVariables = true;
      enable = true;
      configFile.text = ''
        alias k = kubectl
        alias t = talosctl
        alias ausiwausi = shutdown now
        alias nv = nvim
        alias snv = sudo nvim
        alias cat = bat
        alias gs = git status
        alias gd = git diff
        alias ga = git add
        alias gc = git commit
        alias gp = git push
        alias gu = git pull --rebase
        alias gl = git log
        alias gb = git branch
        alias gcl = git clone
        alias gi = git init
        $env.path ++= ["~/.local/bin"]
        $env.path ++= ["~/bin"]
        $env.path ++= ["usr/local/bin"]
        $env.path ++= ["~/.config/emacs/bin"]
        $env.path ++= ["usr/local/bin"]
        $env.path ++= ["~/.krew/bin"]
        $env.EDITOR = "nvim"
      '';
    };
    carapace.enable = true;
    carapace.enableNushellIntegration = true;

    starship = {
      enable = true;
      settings = {
        add_newline = true;
      };
    };
    zoxide.enable = true;
    zoxide.options = [
      "--cmd cd"
    ];
  };
}
