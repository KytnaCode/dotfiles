{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    auto-session = {
      url = "github:kytnacode/auto-session?ref=feat/add-nix-package";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    yume = {
      url = "github:kytnacode/yume";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    yume-bat = {
      url = "github:kytnacode/yume-bat";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    quickshell = {
      url = "github:quickshell-mirror/quickshell?ref=v0.3.2";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    yume-shell = {
      url = "github:kytnacode/yume-shell";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        quickshell.follows = "quickshell";
      };
    };

    hyprland.url = "github:hyprwm/Hyprland";

    hyprcapture = {
      url = "github:gfhdhytghd/HyprCapture/hyprland-master";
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
