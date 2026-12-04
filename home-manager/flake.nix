{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprquickshot = {
      url = "github:jamdon2/hyprquickshot";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    yume = {
      url = "github:kytnacode/yume";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland.url = "github:hyprwm/Hyprland/v0.57.0";

    hy3 = {
      url = "github:outfoxxed/hy3?ref=hl0.57.0"; # where {version} is the hyprland release version
      # or "github:outfoxxed/hy3" to follow the development branch.
      # (you may encounter issues if you dont do the same for hyprland)
      inputs.hyprland.follows = "hyprland";
    };

    shuck = {
      url = "github:ewhauser/shuck";
      # Flake supports x86_64-darwin and current nixpkgs return an evaluation error as it
      # support has been dropped.
      # inputs.nixpkgs.follows = "nixpkgs";
    };

    block-sort-nvim = {
      url = "github:kytnacode/block-sort.nvim/v0.1.2";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    apps.url = "../apps";
  };

  outputs = inputs @ {apps, ...}: let
    modules = import ./modules {inherit apps inputs;};
    overlays = import ./overlays;
  in {
    # Users in ./users need to be not a module but a higher order function that accept `modules` and possibly other
    # internal parameters and return the final home-manager module.
    homeManagerModules = {
      arya = import ./users/arya {inherit modules overlays;};
      sasa = import ./users/sasa {inherit modules;};
    };
  };
}
