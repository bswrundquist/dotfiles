{ config, lib, osConfig, pkgs, ... }: {
  xdg.configFile = {
    "herdr/config.toml".source = ../config/herdr/config.toml;
    "herdr/find-target.py".source = ../config/herdr/find-target.py;
    "herdr/rename-agent.sh".source = ../config/herdr/rename-agent.sh;
    "herdr/new-agent-tab.sh".source = ../config/herdr/new-agent-tab.sh;
    "herdr/worktree-codex".source = ../config/herdr/worktree-codex;
  };

  home.activation.linkHerdrWorktreeCodex = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    herdr_bin=$(PATH="${osConfig.homebrew.brewPrefix}:$HOME/.local/bin:$PATH" command -v herdr)
    run "$herdr_bin" plugin link "${config.xdg.configHome}/herdr/worktree-codex" --enabled
    if "$herdr_bin" status server --json | ${pkgs.jq}/bin/jq -e '.running' >/dev/null; then
      run "$herdr_bin" server reload-config
    fi
  '';
}
