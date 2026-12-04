{ config, lib, pkgs, ... }:

{
  home.stateVersion = "27.05";

  home.username = "lovanto";
  home.homeDirectory = "/${if pkgs.stdenv.isLinux then "home" else "Users"}/${config.home.username}";

  home.sessionVariables = {
    EDITOR = "nvim";
    TZ = "Europe/Moscow";
  };

  nixpkgs.config.allowUnfreePredicate = (_: true);
  home.packages = [
    pkgs._1password-cli
    pkgs.acme-sh
    pkgs.awscli2
    pkgs.bat
    pkgs.bat-extras.batman
    pkgs.btop
    pkgs.bun
    pkgs.cargo
    pkgs.claude-code
    pkgs.codex
    pkgs.curl
    pkgs.dive
    pkgs.duf
    pkgs.dwdiff
    pkgs.eza
    pkgs.fastfetch
    pkgs.fd
    pkgs.fzf
    pkgs.gdown
    pkgs.gdu
    pkgs.gh
    pkgs.git
    pkgs.git-lfs
    pkgs.gnumake
    pkgs.hadolint
    pkgs.helix
    pkgs.jq
    pkgs.just
    pkgs.just-lsp
    pkgs.lazydocker
    pkgs.lazygit
    pkgs.lsof
    pkgs.magic-wormhole-rs
    pkgs.neovim
    pkgs.netcat
    pkgs.nmap
    pkgs.nodejs
    pkgs.pandoc
    pkgs.posting
    pkgs.pueue
    pkgs.pup
    pkgs.pv
    (pkgs.python314.withPackages(ps: with ps; [ requests ]))
    pkgs.ranger
    pkgs.ripgrep
    pkgs.rsync
    pkgs.ruff
    pkgs.rustc
    pkgs.sd
    pkgs.seashells
    pkgs.shadowsocks-rust
    pkgs.socat
    pkgs.speedtest-cli
    pkgs.sysbench
    pkgs.tinyproxy
    pkgs.tldr
    pkgs.tmux
    pkgs.unzip
    pkgs.uv
    pkgs.wdiff
    pkgs.wget
    pkgs.xray
    pkgs.yt-dlp
    pkgs.zoxide
  ];

  programs.home-manager.enable = true;

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    history.size = 10000;
    shellAliases = {
      cat = "bat";
      duf = "duf -theme ansi -only local";
      ldocker = "lazydocker";
      lgit = "lazygit";
      ll = "eza -lhg --git --group-directories-first";
      ls = "eza";
      vim = "nvim";
    };
    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
      {
        name = "vi-mode";
        src = pkgs.zsh-vi-mode;
        file = "share/zsh-vi-mode/zsh-vi-mode.plugin.zsh";
      }
      {
        name = "fast-syntax-highlighting";
        src = pkgs.fetchFromGitHub {
          owner = "zdharma-continuum";
          repo = "fast-syntax-highlighting";
          tag = "v1.56";
          sha256 = "caVMOdDJbAwo8dvKNgwwidmxOVst/YDda7lNx2GvOjY=";
        };
      }
      {
        name = "async";
        src = pkgs.fetchFromGitHub {
          owner = "mafredri";
          repo = "zsh-async";
          tag = "v1.8.6";
          sha256 = "Js/9vGGAEqcPmQSsumzLfkfwljaFWHJ9sMWOgWDi0NI=";
        };
      }
    ];
    initContent = lib.mkMerge [
      (lib.mkBefore "function zvm_config() { ZVM_LINE_INIT_MODE=$ZVM_MODE_INSERT }")
      "source ~/dotfiles/zsh/theme.zsh"
      "source ~/.p10k.zsh"
      "[[ -d ~/arcadia/junk/lovanto/powerlevel10k-prompt-arc ]] && source ~/arcadia/junk/lovanto/powerlevel10k-prompt-arc/arc.zsh"
      "source <(batman --export-env)"
      "zvm_after_init_commands+=(\"source <(fzf --zsh)\")"
      "source <(zoxide init zsh)"
      "fast-theme -q ~/dotfiles/zsh/fast_theme.ini"
      "export PATH=$PATH:~/.local/bin"
    ];
  };

  programs.zsh.autosuggestion = {
    enable = true;
  };

}
