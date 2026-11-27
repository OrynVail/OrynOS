{
  pkgs,
  inputs,
  self,
  ...
}:
{
  imports = [
    "${self}/hosts/ph315/hardware-configuration.nix"
    "${self}/hosts/ph315/windows-drives.nix"

    # NixOS Hardware laptop
    inputs.nixos-hardware.nixosModules.common-cpu-intel
    inputs.nixos-hardware.nixosModules.common-pc-laptop
    inputs.nixos-hardware.nixosModules.common-pc-ssd

    # common
    "${self}/modules/common"

    # Host-specific
    "${self}/modules/mixins/nvidia-laptop.nix"
    "${self}/modules/mixins/secureboot.nix"
  ];

  environment.systemPackages = with pkgs; [
    sbctl
  ];
}
