{ self, ... }:
{
  flake.nixosModules.packages =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        ffmpeg
        yt-dlp
        wget
        imagemagick
        uutils-coreutils-noprefix
        bottom
        eza
        zoxide
        dua
        bazaar
        yazi
        s-tui
        nix-tree
        nix-output-monitor
      ];
      home-manager.users.${self.username} = {
        imports = [ self.homeModules.packages ];
      };
    };

  flake.homeModules.packages =
    { pkgs, ... }:
    {
      home.packages =
        with pkgs;
        [
          qview
          starship-jj
          gnome-calculator
          snapshot
          mission-center
          video-trimmer
          # bitwarden-desktop
          # vesktop
          scrcpy
          qbittorrent
          telegram-desktop
          (discord.override {
            withVencord = true;
            withOpenASAR = true;
          })
          loupe
          unrar
          (self.inputs.ytm.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs {
            postInstall = ''
              install -Dm644 linux/ytm-rs.desktop $out/share/applications/ytm-rs.desktop
              install -Dm644 assets/icon/variants/official.svg $out/share/icons/hicolor/256x256/apps/ytm-rs.svg
              install -Dm644 LICENSE $out/share/licenses/ytm-rs/LICENSE
            '';
          })
          easyeffects
          pinta
          gnome-disk-utility
          drawy
          imhex
        ]
        ++ (with pkgs.kdePackages; [
          okular
          filelight
          kdenlive
        ]);
    };
}
