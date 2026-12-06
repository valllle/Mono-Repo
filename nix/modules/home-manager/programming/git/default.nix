{
  config,
  pkgs,
  nonProd,
  ...
}:
let
  gitUser =
    if nonProd then
      {
        name = "Valentin Baumann";
        email = "valentin@baumann.technology";
        branch = "main";
      }
    else
      {
        name = "Valentin Baumann";
        email = "vb@tessitura.io";
        branch = "master";
      };
in
{
  programs.git = {
    enable = true;
    hooks = {
      commit-msg = pkgs.writeShellScript "commit-msg" ''
        exec ${pkgs.commitlint-rs}/bin/commitlint --edit "$1"
      '';
    };
    settings = {
      user = {
        name = gitUser.name;
        email = gitUser.email;
      };

      init.defaultBranch = gitUser.branch;

      status = {
        branch = true;
        showStash = true;
        showUntrackedFiles = "all";
      };

      pull.rebase = true;
      push.autoSetupRemote = true;
      fetch.prune = true;

      diff = {
        context = 3;
        renames = "copies";
      };
    };
  };

  home.packages = (
    with pkgs;
    [
      delta
      commitlint-rs
    ]
  );

  programs.delta = {
    enable = true;
    enableGitIntegration = true;

    options = {
      line-numbers = true;
      side-by-side = false;
      navigate = true;
      syntax-theme = "Catppuccin Mocha";
      hyperlinks = true;
    };
  };

  home.file = {
    ".commitlintrc.yaml" = {
      text = ''
        # See https://keisukeyamashita.github.io/commitlint-rs/config/default/ for rules
        rules:
          body-empty:
            level: warning
          body-max-length:
            level: error
            length: 72
          description-empty:
            level: error
          description-max-length:
            level: error
            length: 72
          subject-empty:
            level: error
          type-empty:
            level: error
      '';
    };
    ".config/git/hooks/commit-msg" = {
      text = ''
        #!/bin/sh
        exec ${pkgs.commitlint-rs}/bin/commitlint --edit "$1"
      '';
      executable = true;
    };
  };
}
