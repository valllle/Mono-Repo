{ pkgs, ... }:

let
  git-sync-org = pkgs.writeScriptBin "git-sync-org" ''
    #!/usr/bin/env bash
    ORGDIR="$HOME/org"

    cd $ORGDIR || exit 1

    git add .
    git commit --no-verify -m "$(date '+%d-%m-%Y %H:%M:%S')" || exit 0

    git pull --rebase origin main || exit 0
    git push origin main
  '';

in
{
  home.packages = [ git-sync-org ];

  systemd.user.services.git-sync-org = {
    Unit = {
      Description = "Keep Orgfiles in sync with Github";
      Wants = "git-sync-org.timer";
    };
    Service = {
      ExecStart = "${git-sync-org}/bin/git-sync-org";
      Type = "simple";
    };
  };

  systemd.user.timers.git-sync-org = {
    Unit.Description = "Timer for org sync";
    Timer.OnCalendar = "*:0/45";
    Install.WantedBy = [ "timers.target" ];
  };
}
