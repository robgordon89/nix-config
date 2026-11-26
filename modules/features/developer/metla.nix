{ inputs, ... }:
{
  flake.modules.homeManager.metla = {
    imports = [ inputs.metla.homeManagerModules.default ];

    programs.metla = {
      enable = true;
      settings.roots = [ "~/dev" ];
    };
  };
}
