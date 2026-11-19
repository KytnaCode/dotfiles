{apps, ...}: {
  pkgs,
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;
in {
  options.custom.programs.yazi.enable = mkEnableOption "enable yazi";

  config = mkIf config.custom.programs.yazi.enable {
    home.packages = [
      pkgs.yazi
    ];

    xdg.configFile."yazi".source = apps.yazi;
  };
}
