{ pkgs, ... }:
{
  programs.helix = {
    enable = true;
    defaultEditor = true;

    extraPackages = with pkgs; [
      nixfmt
      nil
    ];

    languages.language = [
      {
        name = "nix";
        auto-format = true;
        language-servers = [ "nil" ];
        formatter.command = "nixfmt";
      }
    ];

    settings = {
      editor = {
        line-number = "relative";
      };
      keys = {
        normal = {
          V = [
            "extend_to_line_bounds"
            "select_mode"
          ];
        };
      };
      theme = "material_deep_ocean";
    };
  };
}
