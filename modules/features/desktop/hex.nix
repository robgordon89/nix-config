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
}
