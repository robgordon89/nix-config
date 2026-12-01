{ ... }:
{
  # Local dev: every *.test name resolves to a dedicated loopback (127.0.0.2),
  # where a local router listens on 80/443.
  flake.modules.darwin.localDevenv = {
    launchd.daemons.local-loopback.serviceConfig = {
      ProgramArguments = [
        "/sbin/ifconfig"
        "lo0"
        "alias"
        "127.0.0.2"
      ];
      RunAtLoad = true;
    };

    services.dnsmasq = {
      enable = true;
      addresses."test" = "127.0.0.2";
    };
  };
}
