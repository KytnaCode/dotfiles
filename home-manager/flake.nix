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

    hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";

    yume = {
      url = "github:kytnacode/yume";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    block-sort-nvim = {
      url = "github:kytnacode/block-sort.nvim";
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
