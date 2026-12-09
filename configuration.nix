# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).
{ config, lib, pkgs, ... }:
{
  imports =
    [ 
      ./hardware-configuration.nix
      ./packages.nix
      ./modules
    ];
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
  "nix-command"
  "flakes"
];

  networking.hostName = "Raikashah"; # Define your hostname.

   time.timeZone = "Asia/Tehran";
 users.users.raikashah= {
   isNormalUser = true;
   extraGroups = [ "wheel" "gamemode" "libvirtd"]; # Enable ‘sudo’ for the user.
   packages = with pkgs; [
     tree
   ];
 
 };


   users.users.raikashah.shell = pkgs.zsh;
 

  system.stateVersion = "26.05"; # Did you read the comment?
  services.udev.extraRules = ''
  ATTRS{name}=="Sony Interactive Entertainment DualSense Wireless Controller Touchpad", ENV{LIBINPUT_IGNORE_DEVICE}="1"
  ATTRS{name}=="DualSense Wireless Controller Touchpad", ENV{LIBINPUT_IGNORE_DEVICE}="1"
  SUBSYSTEM=="hidraw", ATTRS{idVendor}=="8089", ATTRS{idProduct}=="0009", MODE="0666" 
'';

}


