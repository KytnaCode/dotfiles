{
  apps,
  inputs,
  ...
}: {
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.custom.programs.neovim;

  # Custom neovim package that allow plugins to be managed by Lazy.nvim but installed by nix,
  # this way is more portable and I can easily reuse my neovim config in other distros.
  my-neovim = pkgs.symlinkJoin {
    inherit (pkgs.neovim-unwrapped) meta passthru lua;

    name = "neovim-unwrapped";
    paths = [pkgs.neovim-unwrapped];
    nativeBuildInputs = [pkgs.makeBinaryWrapper];
    postBuild = ''
      wrapProgram $out/bin/nvim --set NEOVIM_SYSTEM_MANAGED_PLUGINS_PATH "${pkgs.vimUtils.packDir config.programs.neovim.finalPackage.passthru.packpathDirs}/pack/myNeovimPackages/start"
    '';
  };

  block-sort-nvim = inputs.block-sort-nvim.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  options.custom.programs.neovim = {
    enable = mkEnableOption "use dotfiles' neovim configuration";
    defaultEditor = mkEnableOption "set neovim to default editor";
    viAlias = mkOption {
      type = types.bool;
      default = cfg.defaultEditor;
      defaultText = "custom.programs.neovim.defaultEditor";
    };
    vimAlias = mkOption {
      type = types.bool;
      default = cfg.defaultEditor;
      defaultText = "custom.programs.neovim.defaultEditor";
    };
  };

  config = mkIf cfg.enable {
    programs.neovim = {
      inherit (cfg) defaultEditor viAlias vimAlias;

      enable = true;

      package = my-neovim; # Use custom neovim package defined above.

      plugins = with pkgs.vimPlugins; [
        # Motion
        leap-nvim # My favorite motion plugin.

        # Lsp
        blink-cmp # Completion.
        lspkind-nvim # Add vscode-like lspkind indicators to completion menu.
        nvim-lspconfig # LSP config.
        lazydev-nvim # Best Neovim LSP support.

        # UI
        aerial-nvim
        bufferline-nvim # I rarely use the buffer line, but makes me feel more comfortable.
        edgy-nvim # Better layout management. I cannot live without this.
        fidget-nvim # TODO: not yet configured.
        glance-nvim # GoTo, References, etc previewer.
        inputs.yume.packages.${pkgs.stdenv.hostPlatform.system}.default # My neovim theme.
        lsp_signature-nvim ## Show lsp_signature while writing.
        lualine-nvim # Status line.
        tiny-inline-diagnostic-nvim # Inline lsp diagnostics.

        # Utils
        actions-preview-nvim # Previewer for code actions.
        block-sort-nvim # Sort blocks of code (flake input, not from nixpkgs)
        conform-nvim # Auto run formatters.
        gitsigns-nvim # Git utils.
        inputs.auto-session.packages.${pkgs.stdenv.hostPlatform.system}.auto-session # Session management.
        lspsaga-nvim # A bunch of lsp utilities.
        luasnip # Snippet support.
        mini-nvim # A bunch of QoL utilities.
        neo-tree-nvim # File tree.
        neotest # Test runner.
        neotest-golang # Neotest golang adapter.
        nvim-autopairs # Autopairs.
        nvim-lint # Auto run linters.
        nvim-surround # Fast surround keymaps.
        nvim-ts-autotag # Autopairs for html, jsx and tsx tags.
        snacks-nvim
        telescope-fzf-native-nvim # Native fzf implementation for telescope-nvim.
        telescope-nvim # Fuzzy finder.
        toggleterm-nvim # Used for floating term.
        trouble-nvim # Panel for diagnostics.
        vim-fugitive # Useful Git features.
        vimtex # Better latex support.

        # Misc
        FixCursorHold-nvim # Recommended by neotest.
        SchemaStore-nvim # Get json and yaml schemas from SchemaStore.
        ltex_extra-nvim # Handle LanguageTool code actions.
        nui-nvim # UI library, required by other plugins.
        nvim-nio # Required by neotest.
        nvim-treesitter.withAllGrammars # Treesitter grammars.
        nvim-web-devicons # Use Nerdfont icons in UI.
        plenary-nvim # Utility library, required by other plugins.
      ];

      extraPackages = with pkgs; [
        ## C++
        clang-tools
        cmake-language-server
        gersemi

        ## Go
        golangci-lint # Formatter and Linter.
        gopls # LSP.
        gotestsum # Used by neotest-golang.

        ## JS & TS.
        eslint_d # Linter.
        prettierd # Formatter.
        tailwindcss-language-server # Tailwind classes completion.
        typescript-language-server # LSP.
        vscode-langservers-extracted # LSP for HTML, CSS and others.

        ## Latex
        tex-fmt # Formatter.
        texlab # LSP.
        texlivePackages.chktex # Linter.

        ## Lua
        lua-language-server # LSP.
        selene # Linter.
        stylua # Formatter.

        ## Markdown
        rumdl

        ## Nix
        alejandra # Formatter.
        deadnix # Linter.
        nixd # LSP.
        statix # Linter.

        ## Python
        basedpyright # LSP.
        ruff # Linter and Formatter.

        ## QML
        kdePackages.qtdeclarative # LSP.

        ## Rust
        clippy
        rust-analyzer
        rustfmt

        ## SQL
        sqls # LSP.

        ## Shell
        inputs.shuck.packages.${pkgs.stdenv.hostPlatform.system}.default

        ## TOML
        taplo # LSP.

        ## YAML
        yaml-language-server # LSP.
        yamlfmt # Formatter.

        ## Misc
        just-lsp # LSP for justfiles.
        systemd-lsp # LSP for Systemd units.
        ltex-ls-plus # LSP for LanguageTool support.
        nginx-language-server # LSP for NGINX configuration files.

        # Tools
        delta # Required by actions-preview-nvim.
        luajitPackages.jsregexp # Required by luasnip.
        ripgrep # Fast grep.
        zathura # PDF viewer.
      ];

      withNodeJs = true;
      withPython3 = false;
      withRuby = false;
    };

    # Copy dotfiles.
    xdg.configFile."nvim".source = apps.nvim;
  };
}
