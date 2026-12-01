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

  flake.modules.homeManager.hex = {
    home.file.".config/hex/hex.config.ts".source = ./_config/hex.config.ts;
  };
}
