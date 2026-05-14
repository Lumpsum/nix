{ inputs, self, ... }:
{
  flake.nixosConfigurations.home = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.homeConfiguration
      inputs.home-manager.nixosModules.home-manager
      {
        home-manager.extraSpecialArgs = {
          inherit inputs;
          theme = "kanagawa";
        };
        home-manager.users.lumpsum = self.homeModules.lumpsum;
      }
    ];
  };
}
