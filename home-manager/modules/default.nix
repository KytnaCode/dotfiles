{
  apps,
  inputs,
}: {
  bat = import ./bat.nix {inherit apps inputs;};
  direnv = ./direnv.nix;
  git = import ./git.nix {inherit apps;};
  hyprland = import ./hyprland.nix {inherit apps inputs;};
  input = ./input.nix;
  kitty = import ./kitty.nix {inherit apps;};
  languagetool = ./languagetool.nix;
  neovim = import ./neovim.nix {inherit apps inputs;};
  registries = import ./registries.nix {};
  ssh = import ./ssh.nix {inherit apps;};
  starship = import ./starship.nix {inherit apps;};
  tmux = import ./tmux.nix {inherit apps;};
  user-dirs = import ./user-dirts.nix;
  yamlfmt = import ./yamlfmt.nix {inherit apps;};
  yazi = import ./yazi.nix {inherit apps;};
  yume-shell = import ./yume-shell.nix {inherit apps inputs;};
  zellij = import ./zellij.nix {inherit apps;};
  zsh = import ./zsh.nix {inherit apps;};
}
