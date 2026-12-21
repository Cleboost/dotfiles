{
  description = "Cleboost's NixOS and Home Manager configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-master.url = "github:nixos/nixpkgs/master";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hm-pr-zapfast = {
      url = "github:nix-community/home-manager/pull/10178/head";
      flake = false;
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter/cachix";
    };

    luciole = {
      url = "github:noctalia-dev/luciole/cachix";
    };

    umbriel = {
      url = "github:noctalia-dev/umbriel/cachix";
    };

    rustmius = {
      url = "github:Cleboost/Rustmius/cachix";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      flake-parts,
      import-tree,
      noctalia,
      ...
    }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } (
      { config, ... }:
      let
        username = "cleboost";

        desktopHosts = [
          "cleboost-sage"
          "cleboost-brain"
        ];

        mkHost =
          {
            nixpkgsInput ? nixpkgs,
            homeManagerInput ? home-manager,
            extraModules ? [ ],
          }:
          hostName:
          nixpkgsInput.lib.nixosSystem {
            system = "x86_64-linux";
            specialArgs = { inherit inputs hostName username; };
            modules = [
              ./hosts/${hostName}
              homeManagerInput.nixosModules.home-manager
              config.flake.modules.nixos.core
              config.flake.modules.nixos.default
              (nixpkgsInput.lib.mkAliasOptionModule [ "hm" ] [ "home-manager" "users" username ])
              {
                nixpkgs.config.allowUnfree = true;

                home-manager = {
                  useGlobalPkgs = true;
                  useUserPackages = true;
                  backupFileExtension = "backup";
                  overwriteBackup = true;
                  sharedModules = [ "${inputs.hm-pr-zapfast}/modules/programs/zapfast.nix" ];
                  extraSpecialArgs = { inherit inputs hostName username; };
                };
              }
            ]
            ++ extraModules;
          };

        mkDesktopHost = mkHost {
          extraModules = [
            noctalia.nixosModules.default
            inputs.nix-flatpak.nixosModules.nix-flatpak
          ];
        };
      in
      {
        imports = [
          inputs.flake-parts.flakeModules.modules
          (import-tree ./modules)
        ];

        systems = [ "x86_64-linux" ];

        flake = {
          nixosConfigurations = nixpkgs.lib.genAttrs desktopHosts mkDesktopHost;

          packages.x86_64-linux = {
            codex-chatgpt-web =
              nixpkgs.legacyPackages.x86_64-linux.callPackage ./pkgs/codex-chatgpt-web.nix
                { };
            antigravity-cli = nixpkgs.legacyPackages.x86_64-linux.callPackage ./pkgs/antigravity-cli.nix { };
            rakazo = nixpkgs.legacyPackages.x86_64-linux.callPackage ./pkgs/rakazo.nix { };
          };

          formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt;
        };
      }
    );
}
