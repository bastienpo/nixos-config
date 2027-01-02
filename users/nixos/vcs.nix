{ pkgs, ... }:
{
  programs.git = {
    enable = true;
    lfs.enable = true;
  };

  programs.jujutsu.enable = true;

  programs.difftastic = {
    enable = true;
    jujutsu.enable = true;
  };

  programs.mergiraf = {
    enable = true;
    enableJujutsuIntegration = true;
  };

  programs.gh = {
    enable = true;
    extensions = [
      pkgs.gh-stack
      pkgs.gh-poi
    ];
  };
}
