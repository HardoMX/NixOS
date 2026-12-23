{
    description = "NixOS configuration";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
        home-manager = {
            url = "github:nix-community/home-manager/release-26.11";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        sops-nix = {
            url = "github:Mic92/sops-nix";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
        home-manager-unstable = {
            url = "github:nix-community/home-manager/release-26.11";
            inputs.nixpkgs.follows = "nixpkgs-unstable";
        };
        jovian = {
            url = "github:Jovian-Experiments/Jovian-NixOS";
            inputs.nixpkgs.follows = "nixpkgs-unstable";
        };

        shell-config = {
            url = "github:hardomx/shells/main";
            flake = false;
        };
        nvim-config = {
            url = "github:hardomx/nvim/1.12";
            flake = false;
        };
    };

    outputs =
        {
            nixpkgs,
            home-manager,
            sops-nix,
            nixpkgs-unstable,
            home-manager-unstable,
            jovian,
            nvim-config,
            shell-config,
            ...
        }:
        {
            nixosConfigurations = {
                andreas-laptop = nixpkgs.lib.nixosSystem {
                    modules = [
                        ./hosts/laptop/configuration.nix

                        home-manager.nixosModules.home-manager
                        {
                            home-manager.useGlobalPkgs = true;
                            home-manager.useUserPackages = true;
                            home-manager.users.hardo = ./hosts/laptop/home.nix;

                            home-manager.extraSpecialArgs = { inherit nvim-config shell-config; };
                            # Optionally, use home-manager.extraSpecialArgs to pass
                            # arguments to home.nix
                        }

                        sops-nix.nixosModules.sops
                    ];
                };

                andreas-stationar = nixpkgs-unstable.lib.nixosSystem {
                    modules = [
                        ./hosts/stationary/configuration.nix

                        jovian.nixosModules.default

                        home-manager-unstable.nixosModules.home-manager
                        {
                            home-manager.useGlobalPkgs = true;
                            home-manager.useUserPackages = true;
                            home-manager.users.hardo = ./hosts/stationary/home.nix;

                            home-manager.extraSpecialArgs = { inherit nvim-config shell-config; };
                        }

                        sops-nix.nixosModules.sops
                    ];
                };
            };
        };
}
