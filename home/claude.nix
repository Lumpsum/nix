{
  lib,
  config,
  pkgs,
  ...
}:

{
  options = {
    claude.enable = lib.mkEnableOption "enable claude config";
  };

  config = lib.mkIf config.claude.enable {
    nixpkgs.config.allowUnfreePredicate =
      pkg:
      builtins.elem (lib.getName pkg) [
        "claude-code"
      ];
    home.packages = [ pkgs.claude-code ];
    home.file.".claude" = {
      source = ./claude;
      recursive = true;
    };
  };
}
