{
  self,
  ...
}:
{
  flake.homeModules.rickvergunst =
    {
      config,
      pkgs,
      inputs,
      ...
    }@extra:
    let
      oldnvim = inputs.nvim-nix.packages.aarch64-darwin.default;

      inherit (oldnvim.passthru) utils;
      nvim = oldnvim.override (prev: {
        name = "nvim";
        packageDefinitions = prev.packageDefinitions // {
          nvim = utils.mergeCatDefs prev.packageDefinitions.nvim (
            { pkgs, ... }:
            {
              categories = {
                colorscheme = extra.theme;
                adapter = extra.adapter;
              };
            }
          );
        };
      });
    in
    {
      imports = [
        ../../utils/homeManagerOutputsMerge.nix
        self.homeModules.ghostty
        self.homeModules.tmux
        self.homeModules.zshrc
        self.homeModules.k9s
        self.homeModules.yazi
        self.homeModules.wezterm
        self.homeModules.ohmyposh
        self.homeModules.claude
        self.homeModules.sops
      ];

      # fix from https://github.com/Mic92/sops-nix/issues/890
      launchd.agents.sops-nix = pkgs.lib.mkIf pkgs.stdenv.isDarwin {
        enable = true;
        config = {
          EnvironmentVariables = {
            PATH = pkgs.lib.mkForce "/usr/bin:/bin:/usr/sbin:/sbin";
            SOPS_AGE_KEY_FILE = "/Users/rickvergunst/Library/Application Support/sops/age/keys.txt";
          };
        };
      };

      secrets = {
        enable = true;
        generateKey = true;
        ageKeyFile = "/Users/rickvergunst/Library/Application Support/sops/age/keys.txt";
      };

      home.username = "rickvergunst";
      home.stateVersion = "24.11";
      home.homeDirectory = "/Users/rickvergunst";

      home.packages = [
        pkgs.google-cloud-sdk
        pkgs.httpie
        pkgs.lazygit
        pkgs.kind
        pkgs.ripgrep
        pkgs.tmux
        pkgs.watch
        pkgs.pipx
        pkgs.oh-my-posh
        pkgs.uv
        pkgs.podman
        pkgs.utm
        pkgs.firefox
        pkgs.spotify-player
        pkgs.discordo

        nvim
      ];

      programs.git = {
        enable = true;
        settings.user = {
          name = "Lumpsum";
          email = "vergunstje@hotmail.com";
        };
      };

      home.sessionVariables = {
        EDITOR = "nvim";
        BROWSER = "zen-browser";
      };

      k9s.enable = true;
      yazi = {
        enable = true;
        theme = extra.theme;
      };

      zshrc = {
        enable = true;
        openaiApiKey = extra.openaiApiKey or false;
      };

      tmux = {
        enable = true;
        theme = extra.theme;
      };
      ohmyposh = {
        enable = true;
        theme = extra.theme;
      };
      ghostty = {
        enable = true;
        mac = true;
        theme = extra.theme;
      };

      claude.enable = true;

      programs.home-manager.enable = true;
    };
}
