{
  description = "Main NixOs flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    darwin.url = "github:lnl7/nix-darwin";
    darwin.inputs.nixpkgs.follows = "nixpkgs";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvim-nix.url = "github:Lumpsum/nvim-nix";

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        (inputs.import-tree ./modules)
      ];
    };

  #   formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-rfc-style;
  #
  #   nixosConfigurations = {
  #     lumpsum =
  #       let
  #         username = "lumpsum";
  #       in
  #       nixpkgs.lib.nixosSystem {
  #         modules = [
  #           ./hosts/home/configuration.nix
  #
  #           home-manager.nixosModules.home-manager
  #           {
  #             home-manager.extraSpecialArgs = {
  #               inherit inputs;
  #               inherit nvim-nix;
  #               theme = "kanagawa";
  #             };
  #             home-manager.users.lumpsum = import users/${username}/home.nix;
  #           }
  #         ];
  #       };
  #
  #     wsl =
  #       let
  #         username = "wsl";
  #       in
  #       nixpkgs.lib.nixosSystem {
  #         modules = [
  #           ./hosts/${username}/configuration.nix
  #
  #           home-manager.nixosModules.home-manager
  #           {
  #             home-manager.extraSpecialArgs = {
  #               inherit inputs;
  #               inherit nvim-nix;
  #               theme = "kanagawa";
  #             };
  #             home-manager.users.wsl = import users/${username}/home.nix;
  #           }
  #         ];
  #       };
  #   };
  #
  #   darwinConfigurations = {
  #     rickvergunst =
  #       let
  #         username = "rickvergunst";
  #       in
  #       darwin.lib.darwinSystem {
  #         system = "aarch64-darwin";
  #         modules = [
  #           ./hosts/mac/configuration.nix
  #           home-manager.darwinModules.home-manager
  #           {
  #             home-manager.useGlobalPkgs = true;
  #             home-manager.useUserPackages = true;
  #             home-manager.backupFileExtension = "backup";
  #             home-manager.extraSpecialArgs = {
  #               inherit inputs;
  #               inherit nvim-nix;
  #               theme = "catppuccin";
  #               adapter = "claude_code";
  #               openaiApiKey = false;
  #             };
  #             home-manager.users.rickvergunst = import users/${username}/home.nix;
  #           }
  #         ];
  #       };
  #
  #     essent =
  #       let
  #         username = "rickvergunst";
  #       in
  #       darwin.lib.darwinSystem {
  #         system = "aarch64-darwin";
  #         modules = [
  #           ./hosts/mac/configuration.nix
  #           home-manager.darwinModules.home-manager
  #           {
  #             home-manager.useGlobalPkgs = true;
  #             home-manager.useUserPackages = true;
  #             home-manager.backupFileExtension = "backup";
  #             home-manager.extraSpecialArgs = {
  #               inherit inputs;
  #               inherit nvim-nix;
  #               theme = "catppuccin";
  #               adapter = "openai";
  #               openaiApiKey = true;
  #             };
  #             home-manager.users.rickvergunst = import users/${username}/home.nix;
  #           }
  #         ];
  #       };
  #   };
  #   homeConfigurations = {
  #     "lumpsum@Lumpsum" = home-manager.lib.homeManagerConfiguration {
  #       pkgs = nixpkgs.legacyPackages.x86_64-linux; # Home-manager requires 'pkgs' instance
  #       extraSpecialArgs = {
  #         inherit inputs;
  #         inherit nvim-nix;
  #         theme = "ashen";
  #       };
  #       modules = [
  #         users/arch/home.nix
  #       ];
  #     };
  #   };
  #
  # };
}
