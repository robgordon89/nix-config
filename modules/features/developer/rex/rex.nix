{ ... }:
{
  # Rex.app has no cask: installed from the DMG by hand.
  flake.modules.darwin.rex = {
    environment.interactiveShellInit = ''
      if [ -n "$REX_BIN_DIR" ]; then
        export PATH="$REX_BIN_DIR:$PATH"
      fi
    '';
  };

  flake.modules.homeManager.rex = {
    home.file.".config/rex/init.lua".source = ./_config/init.lua;
  };
}
