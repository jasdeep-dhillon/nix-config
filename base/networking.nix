{ ... }:
{
  flake.nixosModules.networking = {
    networking.networkmanager.enable = true;
    networking.firewall = {
      enable = true;
    };
    services.firewalld.enable = true;
  };
}
