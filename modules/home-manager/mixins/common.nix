{
  pkgs,
  lib,
  config,
  ...
}:
let
  commonConfig = {
    home = {
      homeDirectory = lib.mkDefault "/home/${config.home.username}";
      preferXdgDirectories = true;
      enableNixpkgsReleaseCheck = false;
    };
    programs = {
      atuin = {
        enable = true;
        daemon.enable = true;
        flags = [ "--disable-up-arrow" ];
        settings = {
          enter_accept = false;
          auto_sync = false;
          update_check = false;
        };
      };
      carapace = {
        enable = true;
        enableZshIntegration = false;
      };
      direnv = {
        enable = true;
        nix-direnv = {
          enable = true;
        };
      };
      fastfetch.enable = true;
      fd.enable = true;
      git = {
        enable = true;
        ignores = [ ".direnv" ];
      };
      go = {
        enable = true;
        env = {
          GOPATH = "${config.xdg.cacheHome}/go";
          GOBIN = "${config.xdg.dataHome}/go/bin";
        };
        package = lib.mkDefault null;
      };
      lazygit.enable = true;
      man = {
        enable = true;
        generateCaches = true;
      };
      nushell = {
        enable = true;
        plugins = (
          with pkgs.nushellPlugins;
          [
            formats
            gstat
            query
          ]
        );
        settings = {
          show_banner = "short";
          completions.algorithm = "fuzzy";
        };
        environmentVariables = {
          CARAPACE_BRIDGES = "zsh";
          SHELL = lib.hm.nushell.mkNushellInline "$nu.current-exe";
        };
        loadSessionVariables = true;
      };
      ripgrep.enable = true;
      skim.enable = true;
      starship = {
        enable = true;
      };
      zellij = {
        enable = true;
        package = pkgs.zellij-no-terminal;
      };
      zoxide.enable = true;
      zsh.enable = true;
    };
    home.packages = (
      with pkgs;
      [
        kopia
        dua
      ]
    );
    nix.gc = {
      automatic = true;
      dates = "weekly";
      randomizedDelaySec = "1d";
      options = "--delete-older-than 15d";
    };
    home.file = {
      ".config/nushell/autoload".source = ./files/.config/nushell/autoload;
    };
  };
in
{
  imports = [
    ./editor
    ./ssh.nix
    ./wm.nix
  ];
  options.home = {
    desktopEnvironment = lib.mkOption {
      default = null;
      description = "Desktop Environment used for Home";
      type = lib.types.enum [
        null
        "cosmic"
        "gnome"
        "plasma"
      ];
    };
  };
  config = commonConfig;
}
