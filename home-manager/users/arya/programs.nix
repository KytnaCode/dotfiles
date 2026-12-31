{pkgs, ...}: {
  # Managed by custom modules.
  custom.programs = {
    bat.enable = true;

    direnv.enable = true; # direnv and nix-direnv.

    git.enable = true; # VCS.

    hyprland.enable = true; # Window manager.

    kitty.enable = true; # Terminal emulator.

    neovim = {
      # My main editor.
      enable = true;
      defaultEditor = true; # Set EDITOR environment variable.
    };

    ssh = {
      enable = true; # Enable ssh config.
      sshfs.enable = true; # Install sshfs.
      ssh-agent.enable = true; # Enable ssh-agent.
    };

    starship.enable = true; # Shell theme.

    tmux.enable = true; # Better terminal multiplexer.

    yamlfmt = {
      enable = true;
      globalConfig = true;
    };

    yazi.enable = true;

    yume-shell.enable = true;

    zellij.enable = false; # Terminal multiplexer.

    zsh.enable = true; # My shell.
  };

  services = {
    gnome-keyring.enable = true;

    hyprpolkitagent.enable = true; # Enable hyprpolkitagent.

    podman.enable = true; # Enable podman for development.
  };

  home.packages = with pkgs; [
    # Productivity
    brave # Browser.
    vivaldi # Trying out.
    filen-cli # Cloud storage.
    filen-desktop # Cloud storage.
    kdePackages.kclock # Timers and alarm app.
    lunacy # UI Design.
    manuskript # Novel writing software.
    obsidian # Note taking.
    onlyoffice-desktopeditors # Office suite.
    zettlr # Academic writing software.
    zotero # Academic research.

    # Communication
    discord # Messaging app.
    signal-desktop # Messaging app.

    # Entertainment
    spotify # I cannot live without music.

    # Studying
    anki # Flashcards.

    # Util
    kickstart # Templates.
    fzf # Fuzzy search.
    harper # Spell checker.
    jq # Work with JSON in terminal.
    sshfs # Very handy for editing remote files.
    zoxide # Smart cd
    beanquery # Required by obsidian's plugin "beancount ledger".
    beanprice # Same as above.

    # System
    (texliveBasic.withPackages (ps: with ps; [dvipng]))
    bluetui # Bluetooth tui.
    btop # Resource monitor.
    impala # Network tui.
    libnotify # notify-send command.
    libsecret
    podman-compose # Containers.
    rclone # Sync cloud storage. unzip # Handle zip files.
    seahorse # Manage secret service.
    wl-clipboard # Copy and paste from terminal.

    # Misc
    cava
    tree
    godot
  ];
}
