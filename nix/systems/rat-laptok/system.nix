{ config, pkgs, pkgsUnstable, ... }:
{
  boot = {
    extraModulePackages = with config.boot.kernelPackages; [
      v4l2loopback
    ];
    kernelModules = [
      "v4l2loopback"
    ];
  };

  environment.systemPackages = with pkgs; [
    (prismlauncher.override {
      jdks = with pkgs; [
        temurin-jre-bin-25
      ];
    })
  ];

  users.users.rt = {
    isNormalUser = true;
    description = "Rt";
    extraGroups = [
      "networkmanager"
      "wheel"
      "dialout"
      "video"
    ];
    packages = with pkgs; [
      kdePackages.kate
      kdePackages.plasma-keyboard
      zoom-us
      obs-studio
      vlc
      brave
      qpwgraph
      alsa-tools
      alsa-utils
      bottles
    ] ++ (with pkgsUnstable; [
      mixing-station
    ]);
    shell = pkgs.nushell;
  };

  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 16*1024;
  }];

  hardware.sensor.iio.enable = true;
  hardware.bluetooth.enable = true;
  hardware.amd-npu.enable = true;

  services.fprintd.enable = true;
}
