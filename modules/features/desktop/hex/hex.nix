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
    imports = [ ./_hm-module.nix ];

    programs.hex = {
      enable = true;
      settings = import ./_config/settings.nix;
      transformations = ./_config/hex.config.ts;
    };
  };
}
