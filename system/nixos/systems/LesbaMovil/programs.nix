{
  pkgs,
  inputs,
  ...
}: {
  programs = {
    hyprland = {
      enable = true;
      withUWSM = true;
      package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.default;
      portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
    };

    zsh.enable = true;

    steam.enable = true;

    localsend = {
      enable = true;
      openFirewall = true;
    };

    kdeconnect.enable = true;
  };

  environment = {
    pathsToLink = ["/share/zsh"];

    sessionVariables.NIXOS_OZONE_WL = "1";

    systemPackages = with pkgs; [
      # Some utilities I always thank to be present when doing system tasks.
      vim
      wget
      curl
      netcat-gnu
      jq
      efibootmgr
      yq-go
      unzip

      # Enable Qt wayland support
      qt5.qtwayland
      qt6.qtwayland

      # System
      pwvucontrol
    ];
  };
}
