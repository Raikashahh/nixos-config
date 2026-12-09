{config,...}:
{
  programs.mpv = {
    enable = true;

    config = {
      hwdec = "auto";
      profile = "high-quality";
      vo = "gpu-next";
      fullscreen = true;
      keep-open = true;
      gpu-api = "vulkan";
    };
  };
}
