{ pkgs, ... }:

{
  home.packages = with pkgs; [
    bat-extras.batdiff
  ];

  home.sessionPath = [
    "$HOME/.cargo/bin"
  ];

  programs.nushell = {
    enable = true;
    configFile.source = ./files/config.nu;
    shellAliases = {
      vi = "hx";
      vim = "hx";
      nvim = "hx";
      nano = "hx";
      cat = "bat";
    };
    loadSessionVariables = true;
  };

  programs.starship = {
    enable = true;
  };

  programs.carapace = {
    enable = true;
    enableNushellIntegration = true;
  };

  # Fish is used as completer for nu
  programs.fish.enable = true;

  programs.bat = {
    enable = true;
  };

  programs.zoxide = {
    enable = true;
    enableNushellIntegration = true;
  };

  programs.helix = {
    enable = true;
    settings = {
      theme = "catppuccin_mocha";
      editor = {
        statusline.right = ["diagnostics" "primary-selection-length" "selections" "position" "file-encoding"];
        soft-wrap.enable = true;
      };
    };
  };
}
