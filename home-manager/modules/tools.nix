{ pkgs, lib, config, ... }: {
  home = {
    packages = with pkgs; [
      difftastic
      hyperfine
      ripgrep
      yq-go
      dust
      hurl
      bat
      uv
      jq
    ];
  };
  programs.nushell = {
    enable = true;
    extraConfig = ''
    let carapace_completer = {|spans| carapace $spans.0.nushell ...$spans | from json}
    $env.config = {
      history: {
        file_format: "sqlite"
        max_size: 10000
        sync_on_enter: true
      }
      completions: {
        external: {
          enable: true
          max_results: 100
          completer: $carapace_completer
        }
      }
    }
    '';
  };
  programs.carapace = {
    enable                   = true;
    enableBashIntegration    = false;
    enableNushellIntegration = true;
  };
  programs.bash.initExtra = lib.mkAfter ''
    source <(${config.programs.carapace.package}/bin/carapace _carapace bash)
  '';
  programs.zoxide = {
    enable                   = true;
    enableBashIntegration    = true;
    enableNushellIntegration = true;
  };
  programs.mise   = {
    enable                   = true;
    enableBashIntegration    = true;
    enableNushellIntegration = true;
  };
  programs.fzf    = {
    enable                = true;
    enableBashIntegration = true;
    enableNushellIntegration = true;
    # atuin is taking over history display
    historyWidget.bash.command = "";
    historyWidget.nushell.command = "";
  };
  programs.atuin = {
    enable                   = true;
    enableBashIntegration    = true;
    enableNushellIntegration = true;
    daemon                   = {
      enable = true;
    };
    settings                 = {
      style = "full";
    };
  };
  programs.eza    = {
    enable                   = true;
    icons                    = "always";
    enableBashIntegration    = true;
    enableNushellIntegration = false;
  };
  programs.lazygit = {
    enable   = true;
    settings = {
      git = {
        pagers = [
          { externalDiffCommand = "difft --color=always"; }
        ];
      };
    };
  };
}
