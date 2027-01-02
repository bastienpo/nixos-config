{ pkgs, ... }:
{
  imports = [
    ./shell.nix
    ./editor.nix
    ./vcs.nix
  ];

  home.stateVersion = "27.05";

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.devenv = {
    enable = true;
    enableNushellIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableNushellIntegration = true;
  };

  programs.bat.enable = true;
  programs.fd.enable = true;
  programs.jq.enable = true;
  programs.ripgrep.enable = true;

  home.packages = [ pkgs.ast-grep ];
}
