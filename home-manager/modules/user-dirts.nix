{
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;
in {
  options.custom.xdg.user-dirs.enable = mkEnableOption "Enable xdg user dirs";

  config = mkIf config.custom.xdg.user-dirs.enable {
    xdg.userDirs = {
      enable = true;
      createDirectories = true;
      setSessionVariables = true;
    };
  };
}
