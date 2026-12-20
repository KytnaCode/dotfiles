nix-update:
    nix flake update --flake ./system/nixos dotfiles-hm apps

nix-update-full:
    nix flake update --flake ./system/nixos
    nix flake update --flake ./home-manager 
    nix flake update --flake . 

nix-reload: nix-update
    sudo nixos-rebuild switch

fmt:
    nix fmt .
    stylua .

lint:
    statix check .
    deadnix .
    selene .

fetch: setup-scripts
    ./scripts/.venv/bin/python3 scripts/fetch-files.py remote-files.yml

[working-directory('scripts')]
setup-scripts:
    #!/usr/bin/env sh

    if [ ! -d '.venv' ]; then
      python3 -m venv .venv
      .venv/bin/pip3 install -r requirements.txt
    fi
