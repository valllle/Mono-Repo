{
  lib,
  ...
}:

let
  dirs = [
    "$HOME/org/"
    "$HOME/repos/"
    "$HOME/.config/age/"
    "$HOME/.config/sops/age/"
  ];
in
{
  home.activation.ensureDirectories = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    for d in ${lib.concatStringsSep " " dirs}; do
      mkdir -p "$d"
    done
  '';
}
