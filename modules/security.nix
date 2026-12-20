{ ... }:
{
  networking = {
    nftables = {
      enable = true;
    };
    firewall = {
      allowedTCPPorts = [ 53317 ];
      allowedUDPPorts = [ 53317 ];
      enable = true;
    };
  };
  services = {
    # openssh.enable = true;
    gnome.gnome-keyring.enable = true;
  };
  security = {
    # apparmor = {
    # enable = true;
    # killUnconfinedConfinables = true;

    pam = {
      services = {
        greetd.enableGnomeKeyring = true;
        swaylock.enableGnomeKeyring = true;
      };
      # pam something
      loginLimits = [
        {
          domain = "raikashah";
          type = "-";
          item = "rtprio";
          value = "90";
        }
        {
          domain = "raikashah";
          type = "-";
          item = "nice";
          value = "-10";
        }
      ];
    };
  };
}
