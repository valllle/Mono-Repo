{
  inputs,
  ...
}:
{
  imports = [
    inputs.comin.nixosModules.default
  ];

  services.comin = {
    enable = true;
    repositorySubdir = "nix/";
    remotes = [
      {
        name = "origin";
        url = "https://github.com/valllle/Mono-Repo.git";
        branches.main.name = "main";
      }
    ];
  };
}
