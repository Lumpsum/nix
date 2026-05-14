{
  lib,
  # , self
  moduleLocation,
  ...
}:
let
  inherit (lib) mapAttrs mkOption types;
in
{
  options = {
    flake.homeModules = mkOption {
        type = types.lazyAttrsOf types.unspecified;
        default = { };
        apply = mapAttrs (
          k: v: {
            _file = "${toString moduleLocation}#homeModules.${k}";
            imports = [ v ];
          }
        );
        description = ''
          Home modules.

          You may use this for reusable pieces of configuration, service modules, etc.
        '';
      };
    };
}

