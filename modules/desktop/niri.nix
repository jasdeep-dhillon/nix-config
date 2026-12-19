{ self, ... }:
{
  flake.nixosModules.niri =
    { pkgs, ... }:
    {
      imports = with self.nixosModules; [
        sddm
        window-manager
        theme
      ];
      environment.systemPackages = with pkgs; [
        seahorse
      ];
      services.gnome.gnome-keyring.enable = true;
      services.displayManager.defaultSession = "niri";
      services.logind.settings.Login = {
        KillUserProcesses = true;
        IdleActionSec = 1800;
        IdleAction = "suspend-then-hibernate";
      };
      programs.niri = {
        enable = true;
        package = self.packages.${pkgs.stdenv.hostPlatform.system}.niri;
      };
      programs.dux-shell = {
        enable = true;
        package = self.packages.${pkgs.stdenv.hostPlatform.system}.dux-shell;
        excludePackages = [
          pkgs.matugen
          pkgs.cava
        ];
      };

      # Niri Nvidia rule
      environment.etc."nvidia/nvidia-application-profiles-rc.d/50-niri.json".text = ''
        {
          "rules": [
            {
              "pattern": {
                "feature": "procname",
                "matches": "niri"
              },
              "profile": "Limit Free Buffer Pool On Wayland Compositors"
            }
          ],
          "profiles": [
            {
              "name": "Limit Free Buffer Pool On Wayland Compositors",
              "settings": [
                {
                  "key": "GLVidHeapReuseRatio",
                  "value": 0
                }
              ]
            }
          ]
        }
      '';
    };
}
