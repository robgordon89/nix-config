{ ... }:
{
  flake.modules.darwin.hex = {
    homebrew.casks = [
      {
        name = "anomalyco/tap/hex";
        greedy = true;
      }
    ];
  };

  flake.modules.homeManager.hex =
    { lib, ... }:
    {
      home.file.".config/hex/hex.config.ts".source = ./_config/hex.config.ts;

      # Hex rewrites its own settings.json, so set only these keys.
      home.activation.hexSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        if [ -x /opt/homebrew/bin/hex ]; then
          run /opt/homebrew/bin/hex settings apply ${./_config/settings.json}
        fi
      '';
    };
}
