{ lib, config, pkgs, ... }:

{
  options = {
    claude.enable = lib.mkEnableOption "enable claude config";
  };

  config = lib.mkIf config.claude.enable {
    home.packages = [ pkgs.claude-code ];
    home.file.".claude" = {
        source = ./claude;
        recursive = true;
    };
  };
}
