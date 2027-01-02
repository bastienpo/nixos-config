{ pkgs, ... }:
{
  programs.helix = {
    enable = true;
    defaultEditor = true;

    extraPackages = with pkgs; [
      ast-grep
      nixfmt
      nil
    ];

    languages = {
      language-server.ast-grep = {
        command = "ast-grep";
        args = [ "lsp" ];
        required-root-patterns = [
          "sgconfig.yml"
          "sgconfig.yaml"
        ];
      };

      language = [
        {
          name = "nix";
          auto-format = true;
          language-servers = [
            "nil"
            "ast-grep"
          ];
          formatter.command = "nixfmt";
        }
      ];
    };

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
