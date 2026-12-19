{ inputs, self, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      packages.niri = inputs.wrapper-modules.wrappers.niri.wrap {
        inherit pkgs;
        package = pkgs.niri.overrideAttrs (oldAttrs: {
          src = pkgs.fetchFromGitHub {
            owner = "niri-wm";
            repo = "niri";
            rev = "5e10102";
            hash = "sha256-SuBL/9I0OG7dN4e88aXGN/vrXq1u9ndENz5Dd8d6alM=";
          };
          cargoHash = "sha256-Bnrp3LZgSRbouMzFXHMsuRGPwvlcsXouPcItq+BAuzM=";
          env = oldAttrs.env // {
            NIRI_BUILD_COMMIT = "5e10102";
          };
        });
        runtimePkgs = with pkgs; [
          nirius
          xwayland-satellite
          jq
          kdePackages.kirigami.unwrapped
        ];
        imports = with self.nixosModules; [
          niri-input
          niri-layout
          niri-outputs
          niri-rules
          niri-workspace

          niri-binds
          niri-applications
          niri-media
          niri-windows
          niri-start

          dux
        ];
        settings = {
          prefer-no-csd = { };
          environment = {
            QT_QPA_PLATFORMTHEME = "qt6ct";
            NIXOS_OZONE_WL = "1";
            GTK_USE_PORTAL = "1";
          };
          cursor = {
            hide-when-typing = { };
            xcursor-size = self.cursorSize;
          };
          overview = {
            zoom = 0.6;
            backdrop-color = "#181825";
          };
          clipboard = {
            disable-primary = { };
          };
          hotkey-overlay = {
            skip-at-startup = { };
          };
          screenshot-path = "~/Pictures/Screenshots/Screenshot_%Y-%m-%d_%H-%M-%S.png";
          animations = {
            slowdown = 0.5;
          };

          recent-windows = {
            highlight = {
              corner-radius = 16;
            };
          };
        };
      };
    };
}
