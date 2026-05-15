{ inputs, self, ... }:
{
  flake.darwinConfigurations.xccelerated = inputs.darwin.lib.darwinSystem {
    system = "aarch64-darwin";
    modules = [
      self.darwinModules.rickvergunstConfiguration
      inputs.home-manager.darwinModules.home-manager
      {
        home-manager.extraSpecialArgs = {
          inherit inputs;
          theme = "catppuccin";
          adapter = "claude_code";
          openaiApiKey = false;
        };
        home-manager.users.rickvergunst = self.homeModules.rickvergunst;
      }
    ];
  };
}
