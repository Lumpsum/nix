{
  config,
  pkgs,
  inputs,
  nvim-nix,
  ...
}@extra:

{
  imports = [
    ../../home
    inputs.sops-nix.homeManagerModules.sops
  ];

  config = {
    # Home Manager needs a bit of information about you and the paths it should
    # manage.
    home.username = "lumpsum";
    home.homeDirectory = "/home/lumpsum";

    nixpkgs.config.allowUnfree = true;

    # This value determines the Home Manager release that your configuration is
    # compatible with. This helps avoid breakage when a new Home Manager release
    # introduces backwards incompatible changes.
    #
    # You should not change this value, even if you update Home Manager. If you do
    # want to update the value, then make sure to first check the Home Manager
    # release notes.
    home.stateVersion = "24.11"; # Please read the comment before changing.

    nixpkgs.overlays = [
      (final: prev: {
        _7zz = prev._7zz.override { useUasm = true; };
      })
    ];

    # The home.packages option allows you to install Nix packages into your
    # environment.
    home.packages = [
      pkgs.discord
      pkgs.spotify
      pkgs.protonup-ng
      pkgs.cue
      pkgs.fzf
      pkgs.lazygit
      pkgs.jq
      pkgs.ripgrep
      pkgs.tmux
      pkgs.karere
      pkgs.zoxide
      pkgs.eza
      pkgs.unzip
      pkgs.kubectl
      pkgs.htop
      pkgs.fastfetch
      pkgs.direnv
      pkgs.ghostty
      pkgs.age
      pkgs.sops
      pkgs.signal-desktop
      pkgs.spotify-player
      pkgs.discordo
    pkgs.claude-code
      # Custom packages
      nvim-nix.packages."x86_64-linux".default
      inputs.zen-browser.packages."x86_64-linux".default

      pkgs.libvirt-glib
    ];

    sops = {

      age.keyFile = "/home/lumpsum/.config/sops/age/keys.txt";
      age.generateKey = true;

      defaultSopsFile = ../../secrets.yaml;
      defaultSopsFormat = "yaml";

      secrets.gemini_key = { };
      secrets.chatgpt_key = { };
      secrets.claude_code_key = { };
    };

    dconf.settings = {
      "org/virt-manager/virt-manager/connections" = {
        autoconnect = [ "qemu:///system" ];
        uris = [ "qemu:///system" ];
      };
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

    # Let Home Manager install and manage itself.
    programs.home-manager.enable = true;
  };
}
