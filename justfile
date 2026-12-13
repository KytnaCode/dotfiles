nix-update:
    nix flake update --flake ./system/nixos dotfiles-hm apps

nix-update-full:
    nix flake update --flake ./system/nixos
    nix flake update --flake ./home-manager 

nix-reload: nix-update
    sudo nixos-rebuild switch

fmt:
    nix fmt .
    stylua .

lint:
    statix check .
    deadnix .
    selene .

fetch:
    ./scripts/.venv/bin/python3 scripts/fetch-files.py remote-files.yml
