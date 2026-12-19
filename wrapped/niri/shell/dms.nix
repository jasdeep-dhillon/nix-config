{ self, ... }:

{
  flake.nixosModules.dux =
    { pkgs, lib, ... }:
    let
      dms = lib.getExe self.packages.${pkgs.stdenv.hostPlatform.system}.dux-shell;
    in
    {
      runtimePkgs = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.dux-shell
        self.packages.${pkgs.stdenv.hostPlatform.system}.fuzzel
        pkgs.ddcutil
      ];
      settings = {
        spawn-at-startup = [
          [
            dms
            "run"
          ]
        ];
        binds = {
          "Mod+Shift+F5" = {
            spawn = [
              dms
              "kill"
            ];
          };
          "Mod+F5" = {
            spawn = [
              dms
              "run"
            ];
          };
          "Mod+Space" = _: {
            # props.cooldown-ms = 200;
            props.repeat = false;
            props.hotkey-overlay-title = "Launcher";
            content.spawn = [
              dms
              "ipc"
              "call"
              "widget"
              "toggle"
              "launcherButton"
            ];

          };
          "Mod+V" = _: {
            props.repeat = false;
            props.hotkey-overlay-title = "Clipboard";
            content.spawn = [
              dms
              "ipc"
              "call"
              "widget"
              "toggle"
              "clipboard"
            ];
          };
          "Mod+Ctrl+Space" = _: {
            props.repeat = false;
            props.hotkey-overlay-title = "Command Runner";
            content.spawn-sh = ''
              pkill -x fuzzel ||
              sh -c "$(${
                lib.getExe self.packages.${pkgs.stdenv.hostPlatform.system}.fuzzel
              } --lines 0 -d -p 'Run: ' --placeholder=)"
            '';
          };
          "Mod+Period" = _: {
            props.repeat = false;
            props.hotkey-overlay-title = "Emoji Picker";
            content.spawn = [
              dms
              "ipc"
              "call"
              "widget"
              "toggleQuery"
              "launcherButton"
              ":e"
            ];
          };
          "Mod+I" = _: {
            props.repeat = false;
            props.hotkey-overlay-title = "Settings";
            content.spawn = [
              dms
              "ipc"
              "call"
              "settings"
              "open"
            ];
          };
          "Mod+Escape" = _: {
            props.repeat = false;
            props.hotkey-overlay-title = "Power Menu";
            content.spawn = [
              dms
              "ipc"
              "call"
              "powermenu"
              "toggle"
            ];
          };
          "Mod+A" = _: {
            props.repeat = false;
            props.hotkey-overlay-title = "Control Center";
            content.spawn = [
              dms
              "ipc"
              "call"
              "control-center"
              "toggle"
            ];
          };
          "Mod+N" = _: {
            props.repeat = false;
            props.hotkey-overlay-title = "Notifications";
            content.spawn = [
              dms
              "ipc"
              "call"
              "island"
              "open"
              "notifications"
            ];
          };

          XF86MonBrightnessUp = _: {
            props.allow-when-locked = true;
            content.spawn = [
              dms
              "ipc"
              "call"
              "brightness"
              "increment"
              "5"
            ];
          };
          "Mod+XF86AudioRaiseVolume" = _: {
            props.allow-when-locked = true;
            content.spawn = [
              dms
              "ipc"
              "call"
              "brightness"
              "increment"
              "5"
            ];

          };
          "Mod+XF86AudioLowerVolume" = _: {
            props.allow-when-locked = true;
            content.spawn = [
              dms
              "ipc"
              "call"
              "brightness"
              "decrement"
              "5"
            ];
          };
          XF86MonBrightnessDown = _: {
            props.allow-when-locked = true;
            content.spawn = [
              dms
              "ipc"
              "call"
              "brightness"
              "decrement"
              "5"
            ];
          };
          XF86AudioPlay = _: {
            props.allow-when-locked = true;
            content.spawn = [
              dms
              "ipc"
              "call"
              "mpris"
              "playPause"
            ];
          };
          XF86AudioStop = _: {
            props.allow-when-locked = true;
            content.spawn = [
              dms
              "ipc"
              "call"
              "mpris"
              "stop"
            ];
          };
          XF86AudioPrev = _: {
            props.allow-when-locked = true;
            content.spawn = [
              dms
              "ipc"
              "call"
              "mpris"
              "previous"
            ];
          };
          XF86AudioNext = _: {
            props.allow-when-locked = true;
            content.spawn = [
              dms
              "ipc"
              "call"
              "mpris"
              "next"
            ];
          };
        };
        layer-rules = [
          {
            matches = [ { namespace = "^dms:notification-popup$"; } ];
            block-out-from = "screencast";
          }
          {
            matches = [ { namespace = "^dms:blurwallpaper$"; } ];
            place-within-backdrop = true;
          }
        ];
        window-rules = [
          {
            matches = [ { app-id = "^(dev\\.duxlabs\\.shell|com\\.danklinux\\.dms)$"; } ];
            open-floating = true;
          }
        ];
      };
    };
}
