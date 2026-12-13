{
  apps,
  inputs,
  ...
}: {
  lib,
  config,
  pkgs,
  ...
}: {
  options.custom.programs.bat.enable = lib.mkEnableOption "enable bat configuration";

  config = lib.mkIf config.custom.programs.bat.enable {
    home.packages = with pkgs; [
      bat
    ];

    xdg.configFile."bat" = {
      source = apps.bat;
      recursive = true;
    };

    xdg.configFile."bat/themes/yume.tmTheme".source = inputs.yume-bat.batThemeFiles.default;
  };
}
