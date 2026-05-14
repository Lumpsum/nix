{ lib, ... }:
{
  flake.homeModules.sops = { lib, config, pkgs, inputs, ... }: {

    imports = [ inputs.sops-nix.homeManagerModules.sops ];

    options.secrets = {
      enable = lib.mkEnableOption "enable sops secrets";
      ageKeyFile = lib.mkOption {
        type = lib.types.str;
        default = "/home/lumpsum/.config/sops/age/keys.txt";
      };
      generateKey = lib.mkOption {
        type = lib.types.bool;
        default = false;
      };
    };

    config = lib.mkIf config.secrets.enable {
      home.packages = [ pkgs.age pkgs.sops ];

      sops = {
        age.keyFile = config.secrets.ageKeyFile;
        age.generateKey = config.secrets.generateKey;
        defaultSopsFile = ../../../secrets.yaml;
        defaultSopsFormat = "yaml";
        secrets.gemini_key = { };
        secrets.chatgpt_key = { };
        secrets.claude_code_key = { };
      };
    };
  };
}
