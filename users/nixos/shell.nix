{ ... }:
{
  programs.nushell = {
    enable = true;
    settings.show_banner = false;
    shellAliases.cat = "bat -pp";
  };

  programs.starship = {
    enable = true;
    enableNushellIntegration = true;
    settings = {
      add_newline = false;
      format = "[\\(orb\\)](fg:#00008b) $all";
      line_break.disabled = true;
      scan_timeout = 30;
      character = {
        success_symbol = "[➜](green)";
        error_symbol = "[➜](red)";
      };
      directory.truncation_length = 3;
      jobs.disabled = true;
      cmd_duration.min_time = 500;
      username.disabled = true;
      hostname.disabled = true;
      container.disabled = true;
      shell.disabled = true;
    };
  };

  programs.carapace = {
    enable = true;
    enableNushellIntegration = true;
  };

  programs.atuin = {
    enable = true;
    daemon.enable = true;
    enableNushellIntegration = true;
    settings.pty_proxy.enabled = true;
  };

}
