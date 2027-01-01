{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "27.05";

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  virtualisation.docker.enable = true;

  users.users.nixos.shell = "${pkgs.nushell}/bin/nu";
  users.users.nixos.extraGroups = [ "docker" ];
  environment.shells = [ "${pkgs.nushell}/bin/nu" ];
}
