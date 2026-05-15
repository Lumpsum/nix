{
  self,
  ...
}:
{
  flake.homeModules.lumpsum =
    {
      config,
      pkgs,
      inputs,
      ...
    }@extra:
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

      config = {
        nixpkgs.config.allowUnfree = true;

        home.username = "lumpsum";
        home.homeDirectory = "/home/lumpsum";
        home.stateVersion = "25.11";

        nixpkgs.overlays = [
          (final: prev: {
            _7zz = prev._7zz.override { useUasm = true; };
          })
        ];

        home.packages = [
          pkgs.discord
          pkgs.spotify
          pkgs.protonup-ng
          pkgs.lazygit
          pkgs.ripgrep
          pkgs.unzip
          pkgs.htop
          pkgs.fastfetch
          pkgs.signal-desktop
          pkgs.spotify-player
          pkgs.discordo
          pkgs.ghostty
          # Custom packages
          inputs.nvim-nix.packages."x86_64-linux".default
          inputs.zen-browser.packages."x86_64-linux".default

          pkgs.libvirt-glib
        ];

        dconf.settings = {
          "org/virt-manager/virt-manager/connections" = {
            autoconnect = [ "qemu:///system" ];
            uris = [ "qemu:///system" ];
          };
        };

        secrets = {
          enable = true;
          generateKey = true;
        };

        home.sessionVariables = {
          STEAM_EXTRA_COMPAT_TOOLS_PATHS = "/home/lumpsum/.steam/root/compatibilitytools.d";
          EDITOR = "nvim";
          BROWSER = "firefox";
        };

        programs.git = {
          enable = true;
          settings = {
            user = {
              email = "vergunstje@hotmail.com";
              name = "Lumpsum";
            };
            pull.rebase = true;
            init.defaultBranch = "main";
          };
        };

        zshrc = {
          enable = true;
          openaiApiKey = extra.openaiApiKey or false;
        };

        k9s.enable = true;

        yazi.enable = true;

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
          mac = false;
          theme = extra.theme;
        };

        claude.enable = true;

        programs.home-manager.enable = true;
      };
    };
}
