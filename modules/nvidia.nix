{ libs,pkgs,config, ... }:
{

hardware.graphics.enable = true;
hardware.graphics.enable32Bit = true;
services.xserver.videoDrivers = [ "nvidia" ];

hardware.nvidia = {
  modesetting.enable = true;
  open = true;
  nvidiaSettings = true;
  package = config.boot.kernelPackages.nvidiaPackages.latest;
};
boot.blacklistedKernelModules = [ "nouveau" ];
}

