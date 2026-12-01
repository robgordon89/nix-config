# programs.hex for macOS, matching upstream's option names
# (anomalyco/hex nix/hm-module.nix, which is Linux-only). Hex itself is the
# Homebrew cask.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.programs.hex;
  json = pkgs.formats.json { };
  hex = "/opt/homebrew/bin/hex";
in
{
  options.programs.hex = {
    enable = lib.mkEnableOption "Hex local voice dictation";
    settings = lib.mkOption {
      inherit (json) type;
      default = { };
      description = ''
        Settings applied on every activation, keyed as `hex settings list`
        names them. Declared keys overwrite Hex's values; others keep theirs.
      '';
    };
    transformations = lib.mkOption {
      type = lib.types.nullOr lib.types.path;
      default = null;
      description = "Hex config with custom transformations, linked to ~/.config/hex/hex.config.ts.";
    };
  };

  config = lib.mkIf cfg.enable {
    home.file.".config/hex/hex.config.ts" = lib.mkIf (cfg.transformations != null) {
      source = cfg.transformations;
    };

    home.activation.hexSettings = lib.mkIf (cfg.settings != { }) (
      lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        if [ -x ${hex} ]; then
          if ! run ${hex} settings apply ${json.generate "hex-settings.json" cfg.settings}; then
            warnEcho "Hex didn't apply programs.hex.settings; see the message above."
          fi
        fi
      ''
    );
  };
}
