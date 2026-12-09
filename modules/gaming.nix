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
 teamspeak6-client
 vulkan-tools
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
programs.gamemode = {
  enable = true;
  settings = {
  general = {
  renice = 10;
};
 };
  };

}
