{ config, pkgs, ... }:
 
 {
 imports = [
./home
 ];

 home.username = "raikashah";
 home.homeDirectory = "/home/raikashah";
 home.stateVersion = "26.05";
 
 
 
  }
