{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin = {
      url = "github:catppuccin/nix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    krewfile = {
      url = "github:brumhard/krewfile";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    comin = {
      url = "github:nlewo/comin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      ...
    }:
    let
      userName = "valle";
      commonSpecialArgs = {
        inherit inputs userName;
      };

      mkHost =
        {
          hostname,
          laptop,
          nonProd,
          dockerUsage ? true,
        }:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";

          specialArgs = commonSpecialArgs // {
            inherit
              hostname
              laptop
              nonProd
              dockerUsage
              ;
          };

          modules = [
            ./hosts/${hostname}
            ./modules/nixos

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                backupFileExtension = "backup";
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = commonSpecialArgs // {
                  inherit
                    hostname
                    laptop
                    nonProd
                    dockerUsage
                    ;
                };
                users.${userName} = ./modules/home-manager;
              };
            }
          ];
        };

    in
    {
      nixosConfigurations = {
        towNix = mkHost {
          hostname = "towNix";
          laptop = false;
          nonProd = true;
        };

        mediNix = mkHost {
          hostname = "mediNix";
          laptop = true;
          nonProd = true;
        };

        frameNix = mkHost {
          hostname = "frameNix";
          laptop = true;
          nonProd = false;
        };
      };
    };

}
