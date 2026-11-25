{ ... }:
{
  flake.nixosModules.legion =
    {
      config,
      lib,
      pkgs,
      modulesPath,
      ...
    }:

    {
      imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
      ];

      boot.initrd.availableKernelModules = [
        "nvme"
        "xhci_pci"
        "thunderbolt"
        "usbhid"
        "usb_storage"
        "sd_mod"
      ];
      boot.initrd.kernelModules = [ ];
      boot.extraModulePackages = with pkgs; [
        linuxPackages_latest.acpi_call
        linuxPackages_latest.lenovo-legion-module
      ];
      boot.kernelModules = lib.mkAfter [
        "kvm-amd"
        "acpi_call"
        "lenovo-legion-module"
      ];
      fileSystems."/" = {
        device = "/dev/disk/by-uuid/5133c62f-9d54-49fd-9128-8558a789013a";
        fsType = "btrfs";
        options = [ "subvol=@" ];
      };

      fileSystems."/home" = {
        device = "/dev/disk/by-uuid/5133c62f-9d54-49fd-9128-8558a789013a";
        fsType = "btrfs";
        options = [ "subvol=@home" ];
      };

      fileSystems."/boot" = {
        device = "/dev/disk/by-uuid/6C18-F69A";
        fsType = "vfat";
        options = [
          "fmask=0077"
          "dmask=0077"
        ];
      };

      swapDevices = [ ];

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
      hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
    };
}
