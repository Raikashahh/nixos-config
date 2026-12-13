 { config,pkgs, ... }:

  {
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.loader.limine =  {
  enable = true;
  secureBoot.enable = true;
  };
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelModules = [ "ntsync" ];
  boot.kernel.sysctl = {
  "vm.max_map_count" = 2147483642;
  "vm.swappiness" = 10;
  "vm.vfs_cache_pressure" = 50;
};
  }
