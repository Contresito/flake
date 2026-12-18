{ ... }:
{
  # Nvidia drivers
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
  };

  powerManagement.cpuFreqGovernor = "performance";

  # Don't use integrated graphics
  boot.kernelParams = [ "module_blacklist=amdgpu" ];

  # Mount THE VOID drive
  fileSystems."/home/arepita/void" = {
    device = "/dev/disk/by-uuid/4209c52b-f30d-49d5-baf7-4e3093de8261";
    fsType = "ext4";
    options = [
      "nofail"
      "rw"
    ];
  };

  # Building config
  nix.settings = {
    max-jobs = 3;
    cores = 4;
  };
  systemd.services.nix-daemon.serviceConfig = {
    MemoryMax = "24G";
    MemoryHigh = "20G";
  };
  zramSwap = {
    enable = true;
    memoryPercent = 50;
    algorithm = "zstd";
  };

  hardware.alsa.enablePersistence = true;
}
