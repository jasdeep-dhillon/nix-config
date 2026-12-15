{ ... }:
{
  flake.nixosModules.window-manager =
    { pkgs, ... }:
    {

      environment.systemPackages = with pkgs; [
        wiremix
        wl-clipboard
        hyprpicker
        runapp
        quickshell
        nautilus
        nautilus-python
        file-roller
        kdePackages.dolphin
      ];
      environment.etc."/xdg/menus/applications.menu".text =
        builtins.readFile "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";
      services.gnome.sushi.enable = true;
      programs.nautilus-open-any-terminal = {
        enable = true;
        terminal = "kitty";
      };
      xdg.portal.enable = true;
      xdg.mime.enable = true;
      xdg.menus.enable = true;
    };
}
