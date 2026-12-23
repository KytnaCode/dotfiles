{
  outputs = {self, ...}: {
    bat = self + "/bat";
    git = {
      config = self + "/git/config";
      ignorefile = self + "/git/global.gitignore";
    };
    hyprland = self + "/hyprland";
    kitty = self + "/kitty";
    nvim = self + "/nvim";
    ssh = self + "/ssh/config";
    starship = self + "/starship/starship.toml";
    tmux = self + "/tmux";
    yamlfmt = self + "/yamlfmt";
    yazi = self + "/yazi";
    yume-shell = self + "/yume-shell";
    zellij = self + "/zellij";
    zsh = {
      zshrc = self + "/zsh/.zshrc";
      plugins = self + "/zsh/.zsh_plugins.txt";
      config = self + "/zsh/config";
    };
  };
}
