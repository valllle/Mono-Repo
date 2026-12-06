{
  config,
  pkgs,
  ...
}:

let
  keysDir = ../../../../keys;
  sshDir = "${config.home.homeDirectory}/.ssh";
  ageDir = "${config.home.homeDirectory}/.config/sops/age";
in
{
  sops = {
    age.keyFile = "${ageDir}/keys.txt";

    secrets = {
      ssh-key = {
        sopsFile = "${keysDir}/sealed-id_ed25519";
        format = "binary";
        path = "${sshDir}/id_ed25519";
        mode = "0600";
      };
    };
  };

  home.file = {
    ".ssh/id_ed25519.pub".source = "${keysDir}/id_ed25519.pub";

    ".ssh/config".text = ''
      Host *
        AddKeysToAgent yes
        IdentityFile ~/.ssh/id_ed25519
    '';
  };
}
