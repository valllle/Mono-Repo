{
  # add /.local to $PATH
  environment.variables = {
    NIXOS_OZONE_WL = "1";
    PATH = [
      "\${HOME}/.local/bin"
      "\${HOME}/.go/bin"
    ];
    NIXPKGS_ALLOW_UNFREE = "1";
  };
}
