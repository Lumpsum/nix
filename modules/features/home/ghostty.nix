{ lib, ... }:

{
  flake.homeModules.ghostty =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {

      options = {
        ghostty.enable = lib.mkEnableOption "enable ghostty config";
        ghostty.mac = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
        ghostty.theme = lib.mkOption {
          type = lib.types.str;
          default = "kanagawa";
        };
      };

      config = lib.mkIf config.ghostty.enable {
        home = {
          packages = lib.optionals (!pkgs.stdenv.isDarwin) [ pkgs.ghostty ];

          file."${config.xdg.configHome}/ghostty/themes" = {
            source = ./ghostty/themes;
            recursive = true;
          };

          file."${config.xdg.configHome}/ghostty/config" = {
            source = builtins.toFile "test.txt" "font-family = JetBrains Mono
font-size = 20

cursor-style = bar

theme = ${
              if config.ghostty.theme == "kanagawa" then
                "Kanagawa Wave"
              else if config.ghostty.theme == "catppuccin" then
                "catppuccin-mocha"
              else if config.ghostty.theme == "ashen" then
                "ashen"
              else if config.ghostty.theme == "gruvbox" && config.ghostty.mac then
                "GruvboxDark"
              else if config.ghostty.theme == "monoglow" then
                "monoglow"
              else
                abort "invalid ghostty theme"
            }";
          };
        };

      };
    };
}
