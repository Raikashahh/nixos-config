{ config, ... }:
 { 
  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [ 53317 ];
  networking.firewall.allowedUDPPorts = [ 53317 ];
  # Or disable the firewall altogether.
  networking.firewall.enable = true;

  #Keyrings
  services.gnome.gnome-keyring.enable = true;
  security.pam.services = {
  greetd.enableGnomeKeyring = true;
  swaylock.enableGnomeKeyring = true;};
  # #AppArmor
  # security.apparmor.enable = true;
  # security.apparmor.killUnconfinedConfinables = true;
  # pam something
  security.pam.loginLimits = [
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
  }
