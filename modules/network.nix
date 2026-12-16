{ ... }:
{
  networking = {
    networkmanager.enable = true;
    # proxy.default = "http://127.0.0.1:10808";
    extraHosts = ''
      127.0.0.1 blacklist.teamspeak.com
      127.0.0.1 blacklist2.teamspeak.com
    '';
  };
  # services.resolved.enable = true;
  # services.resolved.settings.Resolve.DNS = ["178.22.122.101" "185.51.200.1"];
  # services.resolved.settings.Resolve.fallbackDns = ["8.8.8.8"];

}
