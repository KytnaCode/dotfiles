{
  inputs,
  apps,
  ...
}: {
  pkgs,
  config,
  lib,
  ...
}: let
  inherit (lib) mkEnableOption mkIf;
in {
  options.custom.programs.yume-shell.enable = mkEnableOption "enable yume-shell";

  config = mkIf config.custom.programs.yume-shell.enable {
    home.packages = [
      inputs.quickshell.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    xdg.configFile = {
      "quickshell/yume".source = inputs.yume-shell.quickshellConfigs.default;

      "yume-shell".source = apps.yume-shell;
    };
  };
}
