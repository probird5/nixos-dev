{ lib, ... }:

{
  # Replace this stub after installing on the target system:
  # sudo nixos-generate-config --show-hardware-config > hosts/dev/hardware-configuration.nix
  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };

  boot.initrd.availableKernelModules = lib.mkDefault [ ];
  boot.kernelModules = lib.mkDefault [ ];
}
