{config,pkgs,...}:
{
environment.systemPackages = with pkgs;
[
     (prismlauncher.override {
    additionalPrograms = [ ffmpeg ];
    jdks = [
      jdk21
      jdk8
      jdk17
      graalvmPackages.graalvm-ce
    ];
  })
    (bottles.override { removeWarningPopup = true; })
      (lutris.override {
    extraLibraries = pkgs: [ ];
    extraPkgs = pkgs: [
    umu-launcher
    ];
  })
(heroic.override {
  extraPkgs = pkgs': with pkgs'; [
    gamescope
    gamemode

  ];
})
 umu-launcher
 mangohud
 dxvk
 wineWow64Packages.stable
 winetricks
 protontricks
 vulkan-tools
 discord
];
programs.gamescope = {
enable = true;
};
programs.steam = {
  enable = true;
  extraCompatPackages = with pkgs; [
  proton-ge-bin
  ];
};
programs.obs-studio = {
  enable = true;
  package = (
    pkgs.obs-studio.override {
  cudaSupport = true;
      }
    );
  enableVirtualCamera = true;
  plugins = with pkgs.obs-studio-plugins; [
  droidcam-obs
    ];
  };
programs.gamemode = {
  enable = true;
  settings = {
  general = {
  renice = 10;
};
 };
  };

}
