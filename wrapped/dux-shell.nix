{ self, inputs, ... }:
{
  flake.wrappers-modules.dux-shell = inputs.wrapper-modules.lib.wrapModule (
    {
      config,
      wlib,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [ wlib.modules.default ];
      options = {
        generatedConfigDirname = lib.mkOption {
          type = lib.types.str;
          default = "${config.binName}";
          description = "Name of the directory which is created to store dms config";
          apply = x: lib.removePrefix "/" (lib.removeSuffix "/" x);
        };
        configDrvOutput = lib.mkOption {
          type = lib.types.str;
          default = config.outputName;
          description = "Name of the derivation output where the generated dms settings is output to.";
        };
        configPlaceholder = lib.mkOption {
          type = lib.types.str;
          default = "${placeholder config.configDrvOutput}/${config.generatedConfigDirname}";
          readOnly = true;
          description = ''
            The placeholder for the generated config directory.

            Use this inside the module to place files in an ad-hoc manner within it.

            Outside of the module, you should instead use `wrapped-dux-shell.generatedConfig` to get the path.
          '';
        };
        settings = lib.mkOption {
          type = wlib.types.structuredValueWith { typeName = "JSON"; };
          default = { };
          description = ''
            Dux shell configuration settings as an attribute set,
            to be written to settings.json`.
          '';
        };
        colors = lib.mkOption {
          type = wlib.types.structuredValueWith { typeName = "JSON"; };
          default = { };
          description = ''
            Dux shell color configuration as an attribute set
          '';
        };
      };

      config = {
        passthru.generatedConfig = "${
          config.wrapper.${config.configDrvOutput}
        }/${config.generatedConfigDirname}";
        constructFiles.settings = {
          content = builtins.toJSON config.settings;
          output = lib.mkOverride 0 config.configDrvOutput;
          relPath = lib.mkOverride 0 "dms/settings.json";
        };
        constructFiles.colors = {
          content = builtins.toJSON config.colors;
          output = lib.mkOverride 0 config.configDrvOutput;
          relPath = lib.mkOverride 0 "dms/themes/custom/theme.json";
        };
        package = lib.mkDefault self.inputs.dms.packages.${pkgs.stdenv.hostPlatform.system}.dms-shell;
        meta.maintainers = [ "Arc" ];
      };
    }
  );
  perSystem =
    { pkgs, ... }:
    {
      packages.dux-shell = self.wrappers-modules.dux-shell.wrap {
        inherit pkgs;
        settings =

          {
            dmsWindowsFloatingSeeded = [
              "niri"
            ];
            configVersion = 52;
            barConfigs = [
              {
                id = "default";
                name = "Main Bar";
                enabled = true;
                position = 1;
                screenPreferences = [
                  "all"
                ];
                showOnLastDisplay = true;
                leftWidgets = [
                  {
                    id = "island";
                    enabled = true;
                  }
                ];
                centerWidgets = [
                  "launcherButton"
                  {
                    id = "workspaceSwitcher";
                    enabled = true;
                    workspaceIndicatorStyle = "expressive";
                    workspaceIndicatorCompact = false;
                    workspaceIndicatorRoundness = -1;
                    showWorkspaceIndex = false;
                    showWorkspaceName = false;
                    showWorkspaceApps = true;
                    maxWorkspaceIcons = 10;
                    workspaceAppIconSizeOffset = 6;
                    showOccupiedWorkspacesOnly = false;
                    showSpecialWorkspaces = true;
                    overflowMode = "section";
                    groupWorkspaceApps = false;
                    workspaceActiveAppHighlightEnabled = true;
                    workspaceFollowFocus = false;
                    workspaceUnfocusedAppsFullOpacity = false;
                  }
                ];
                rightWidgets = [
                  {
                    id = "privacyIndicator";
                    enabled = true;
                  }
                  "systemTray"
                  {
                    id = "dankKDEConnect";
                    enabled = true;
                  }
                  {
                    id = "clipboard";
                    enabled = true;
                  }
                  {
                    enabled = true;
                    id = "sysmon";
                    popout = "processes";
                    metrics = [
                      {
                        device = "cpu";
                        vals = [
                          "usage"
                        ];
                      }
                    ];
                  }
                  {
                    id = "controlCenterButton";
                    enabled = true;
                    scrollEnabled = true;
                    showMicIcon = false;
                    showMicPercent = false;
                    showBrightnessIcon = true;
                    showBrightnessPercent = false;
                    showAudioPercent = false;
                    showBatteryIcon = false;
                    showIdleInhibitorIcon = true;
                    showDoNotDisturbIcon = true;
                  }
                ];
                spacing = 0;
                innerPadding = 2;
                barInsetPadding = -1;
                barLengthPadding = 0;
                barLengthMode = "full";
                barLengthPercent = 80;
                bottomGap = 0;
                attachToScreenEdge = true;
                followInterfaceStyle = false;
                transparency = 0.9;
                surfaceColor = "default";
                surfaceCustomColor = "#6750A4";
                widgetFollowInterfaceStyle = true;
                widgetTransparency = 1;
                squareCorners = true;
                noBackground = false;
                widgetStyle = "segments";
                maximizeWidgetIcons = false;
                maximizeWidgetText = false;
                widgetPadding = 8;
                batteryColorMode = "theme";
                gothCornersEnabled = false;
                gothCornerRadiusOverride = false;
                gothCornerRadiusValue = 12;
                borderEnabled = false;
                borderColor = "surfaceText";
                borderOpacity = 1;
                borderThickness = 1;
                widgetOutlineEnabled = false;
                widgetOutlineColor = "primary";
                widgetOutlineOpacity = 1;
                widgetOutlineThickness = 1;
                fontScale = 1;
                iconScale = 1;
                autoHide = true;
                autoHideStrict = false;
                autoHideDelay = 120;
                showOnWindowsOpen = true;
                openOnOverview = true;
                visible = true;
                popupGapsAuto = true;
                popupGapsManual = 4;
                maximizeDetection = true;
                useOverlayLayer = false;
                hideOnFullscreen = false;
                scrollEnabled = true;
                scrollXBehavior = "focusWindow";
                scrollYBehavior = "workspace";
                middleClickAction = "none";
                rightClickAction = "control-center";
                clickActionFollowMouse = true;
                shadowIntensity = 0;
                shadowOpacity = 60;
                shadowColorMode = "default";
                shadowCustomColor = "#000000";
                shadowDirectionMode = "inherit";
                shadowDirection = "top";
                clickThrough = false;
                hoverPopouts = false;
                hoverPopoutDelay = 150;
                island = false;
                dot = false;
                scrollExtendToEdge = true;
                islandPalette = "default";
                islandHighContrast = false;
                islandCompactThickness = 32;
              }
              {
                id = "dot1797659425549";
                name = "Dot";
                enabled = false;
                position = 1;
                screenPreferences = [
                  "all"
                ];
                showOnLastDisplay = true;
                leftWidgets = [
                  "launcherButton"
                  {
                    id = "workspaceSwitcher";
                    enabled = true;
                    workspaceIndicatorStyle = "expressive";
                    workspaceIndicatorCompact = false;
                    workspaceIndicatorRoundness = -1;
                    showWorkspaceIndex = false;
                    showWorkspaceName = false;
                    showWorkspaceApps = true;
                    maxWorkspaceIcons = 10;
                    workspaceAppIconSizeOffset = 6;
                    showOccupiedWorkspacesOnly = false;
                    showSpecialWorkspaces = true;
                    overflowMode = "section";
                    groupWorkspaceApps = false;
                    workspaceActiveAppHighlightEnabled = true;
                    workspaceFollowFocus = false;
                    workspaceUnfocusedAppsFullOpacity = false;
                  }
                ];
                centerWidgets = [

                ];
                rightWidgets = [
                  "systemTray"
                  {
                    id = "clipboard";
                    enabled = true;
                  }
                  {
                    enabled = true;
                    id = "sysmon";
                    popout = "processes";
                    metrics = [
                      {
                        device = "cpu";
                        vals = [
                          "usage"
                        ];
                      }
                    ];
                  }
                  {
                    id = "controlCenterButton";
                    enabled = true;
                    scrollEnabled = true;
                    showMicIcon = false;
                    showMicPercent = false;
                    showBrightnessIcon = true;
                    showBrightnessPercent = false;
                    showAudioPercent = false;
                    showBatteryIcon = false;
                    showIdleInhibitorIcon = true;
                    showDoNotDisturbIcon = true;
                  }
                ];
                spacing = 0;
                innerPadding = 2;
                barInsetPadding = -1;
                barLengthPadding = 0;
                barLengthMode = "full";
                barLengthPercent = 80;
                bottomGap = 0;
                attachToScreenEdge = true;
                followInterfaceStyle = false;
                transparency = 1;
                surfaceColor = "default";
                surfaceCustomColor = "#6750A4";
                widgetFollowInterfaceStyle = true;
                widgetTransparency = 1;
                squareCorners = false;
                noBackground = false;
                widgetStyle = "segments";
                maximizeWidgetIcons = false;
                maximizeWidgetText = false;
                widgetPadding = 8;
                batteryColorMode = "theme";
                gothCornersEnabled = true;
                gothCornerRadiusOverride = false;
                gothCornerRadiusValue = 12;
                borderEnabled = false;
                borderColor = "surfaceText";
                borderOpacity = 1;
                borderThickness = 1;
                widgetOutlineEnabled = false;
                widgetOutlineColor = "primary";
                widgetOutlineOpacity = 1;
                widgetOutlineThickness = 1;
                fontScale = 1;
                iconScale = 1;
                autoHide = false;
                autoHideStrict = false;
                autoHideDelay = 250;
                showOnWindowsOpen = false;
                openOnOverview = false;
                visible = true;
                popupGapsAuto = true;
                popupGapsManual = 4;
                maximizeDetection = true;
                useOverlayLayer = false;
                hideOnFullscreen = false;
                scrollEnabled = true;
                scrollXBehavior = "focusWindow";
                scrollYBehavior = "workspace";
                middleClickAction = "none";
                rightClickAction = "control-center";
                clickActionFollowMouse = true;
                shadowIntensity = 0;
                shadowOpacity = 60;
                shadowColorMode = "default";
                shadowCustomColor = "#000000";
                shadowDirectionMode = "inherit";
                shadowDirection = "top";
                clickThrough = false;
                hoverPopouts = false;
                hoverPopoutDelay = 150;
                island = false;
                dot = true;
                scrollExtendToEdge = true;
                islandPalette = "default";
                islandHighContrast = false;
                islandCompactThickness = 32;
              }
            ];
            dashOptions = {
              media = {
                artStyle = "squircle";
                lyrics = false;
                smoothLyrics = false;
              };
            };
            density = "comfortable";
            currentThemeCategory = "custom";
            customThemeFile = "/home/arc/.config/dms/themes/catppuccin/theme.json";
            currentThemeName = "custom";
            registryThemeVariants = {
              catppuccin = {
                dark = {
                  flavor = "mocha";
                  accent = "lavender";
                };
              };
            };
            interfaceStyle = "expressive";
            blurLayerOutlineOpacity = 0;
            blurBorderEnabled = false;
            blurEnabled = false;
            blurBorderSeeded = true;
            motionDuration = 0;
            dockConfigs = [
              {
                id = "dock";
                name = "Dock";
                enabled = false;
                screenPreferences = [
                  "all"
                ];
                showOnLastDisplay = true;
                position = 3;
                mode = "taskbar";
                middleClickAction = "close";
                taskbarAlign = "end";
                widgetExpansion = "popout";
                iconSize = 42;
                spacing = 8;
                itemSpacing = 8;
                margin = 8;
                bottomGap = 0;
                transparency = 1;
                followInterfaceStyle = true;
                autoHide = false;
                smartAutoHide = false;
                useOverlayLayer = false;
                editOnRightClick = false;
                showEditWidgetsInContextMenu = true;
                showOnFullscreen = false;
                openOnOverview = false;
                groupByApp = false;
                separatePinnedAndRunningApps = false;
                showRunningApps = true;
                restoreSpecialWorkspaceOnClick = false;
                isolateDisplays = false;
                indicatorStyle = "circle";
                borderEnabled = false;
                borderColor = "surfaceText";
                borderOpacity = 1;
                borderThickness = 1;
                launcherEnabled = true;
                launcherLogoMode = "os";
                launcherLogoCustomPath = "";
                launcherLogoColorOverride = "";
                launcherLogoSizeOffset = 0;
                launcherLogoBrightness = 0.5;
                launcherLogoContrast = 1;
                maxVisibleApps = 0;
                maxVisibleRunningApps = 0;
                showOverflowBadge = true;
                showTrash = false;
                trashFileManager = "default";
                trashCustomCommand = "";
                magnification = false;
                magnificationScale = 130;
                magnificationProfile = "parabolic";
                magnificationExpand = false;
                order = [

                ];
                widgets = [
                  {
                    id = "dock_launcher";
                    widgetId = "dockLauncher";
                    enabled = true;
                  }
                  {
                    id = "dock_apps";
                    widgetId = "appsDock";
                    enabled = true;
                  }
                  {
                    id = "dock_trash";
                    widgetId = "dockTrash";
                    enabled = true;
                  }
                ];
              }
            ];
            lockScreenWidgetInstances = [
              {
                id = "lock_clock";
                widgetType = "desktopClock";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                  style = "expressive";
                  transparency = 0;
                  weight = 0;
                  twoTone = true;
                  showDate = false;
                  showDigitalSeconds = false;
                  showAnalogNumbers = false;
                  showAnalogSeconds = true;
                  autoPosition = false;
                  colorMode = "default";
                  customColor = "#ffffff";
                };
              }
              {
                id = "lock_date";
                widgetType = "lockDate";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                  format = "short";
                  colorMode = "default";
                  customColor = "#ffffff";
                };
              }
              {
                id = "lock_auth";
                widgetType = "lockAuth";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                  style = "expressive";
                  profileVisibility = "always";
                  passwordVisibility = "always";
                };
              }
              {
                id = "lock_notifications";
                widgetType = "lockNotifications";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                  mode = 2;
                };
              }
              {
                id = "lock_status";
                widgetType = "lockStatus";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                  showMediaPlayer = true;
                  showWeather = true;
                  background = false;
                };
              }
              {
                id = "lock_power";
                widgetType = "lockPower";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                  shape = "round";
                };
              }
            ];
            greeterWidgetInstances = [
              {
                id = "lock_clock";
                widgetType = "desktopClock";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                  style = "expressive";
                  transparency = 0;
                  weight = 0;
                  twoTone = true;
                  showDate = false;
                  showDigitalSeconds = false;
                  showAnalogNumbers = false;
                  showAnalogSeconds = true;
                  autoPosition = false;
                  colorMode = "default";
                  customColor = "#ffffff";
                };
              }
              {
                id = "lock_date";
                widgetType = "lockDate";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                  format = "short";
                  colorMode = "default";
                  customColor = "#ffffff";
                };
              }
              {
                id = "lock_auth";
                widgetType = "lockAuth";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                  style = "expressive";
                  profileVisibility = "always";
                  passwordVisibility = "always";
                };
              }
              {
                id = "lock_status";
                widgetType = "lockStatus";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                  showMediaPlayer = true;
                  showWeather = true;
                  background = false;
                };
              }
              {
                id = "lock_power";
                widgetType = "lockPower";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                  shape = "round";
                };
              }
              {
                id = "greeter_session";
                widgetType = "greeterSession";
                enabled = true;
                config = {
                  displayPreferences = [
                    "all"
                  ];
                  syncPositionAcrossScreens = true;
                };
              }
            ];
            lockScreenShowPowerActions = true;
            lockPamExternallyManaged = true;
            configProfilePickerView = "carousel";
            controlCenterEditLayout = "docked";
            controlCenterWidgets = [
              {
                id = "user";
                enabled = true;
                w = 3.5;
                h = 1;
                col = 0;
                row = 0;
              }
              {
                id = "settings";
                enabled = true;
                w = 1;
                h = 1;
                small = true;
                col = 4;
                row = 0;
              }
              {
                id = "lock";
                enabled = true;
                w = 1;
                h = 1;
                small = true;
                col = 5;
                row = 0;
              }
              {
                id = "power";
                enabled = true;
                w = 1;
                h = 1;
                small = true;
                col = 6;
                row = 0;
              }
              {
                id = "brightnessSlider";
                enabled = true;
                w = 3.5;
                h = 1;
                small = true;
                col = 0;
                row = 1;
              }
              {
                id = "volumeSlider";
                enabled = true;
                w = 3.5;
                h = 1;
                small = true;
                col = 3.5;
                row = 2;
              }
              {
                id = "wifi";
                enabled = true;
                w = 3.5;
                h = 1;
                col = 0;
                row = 2;
              }
              {
                id = "bluetooth";
                enabled = true;
                w = 3.5;
                h = 1;
                col = 3.5;
                row = 3;
              }
              {
                id = "audioOutput";
                enabled = true;
                w = 3.5;
                h = 1;
                col = 0;
                row = 3;
              }
              {
                id = "audioInput";
                enabled = true;
                w = 3.5;
                h = 1;
                col = 3.5;
                row = 4;
              }
              {
                id = "diskUsage";
                enabled = true;
                w = 3.5;
                h = 1;
                col = 0;
                row = 5;
              }
              {
                id = "doNotDisturb";
                enabled = true;
                w = 3.5;
                h = 1;
                col = 0;
                row = 4;
              }
              {
                id = "runningApps";
                enabled = true;
                w = 7;
                h = 1;
                small = true;
                col = 0;
                row = 8;
              }
              {
                id = "quickTiles";
                enabled = true;
                w = 7;
                h = 1;
                instanceId = "mxtz7y2t2qq12jassf67r1oc901f9a";
                col = 0;
                row = 7;
                background = true;
              }
              {
                id = "idleInhibitor";
                enabled = true;
                w = 3.5;
                h = 1;
                group = "mxtz7y2t2qq12jassf67r1oc901f9a";
              }
              {
                id = "screenshot";
                enabled = true;
                w = 3.5;
                h = 1;
                group = "mxtz7y2t2qq12jassf67r1oc901f9a";
              }
              {
                id = "darkMode";
                enabled = true;
                w = 3.5;
                h = 1;
                group = "mxtz7y2t2qq12jassf67r1oc901f9a";
              }
              {
                id = "airplaneMode";
                enabled = true;
                w = 3.5;
                h = 1;
                group = "mxtz7y2t2qq12jassf67r1oc901f9a";
              }
              {
                id = "nightMode";
                enabled = true;
                w = 3.5;
                h = 1;
                group = "mxtz7y2t2qq12jassf67r1oc901f9a";
              }
              {
                id = "builtin_tailscale";
                enabled = true;
                w = 3.5;
                h = 1;
                group = "mxtz7y2t2qq12jassf67r1oc901f9a";
              }
              {
                id = "builtin_vpn";
                enabled = true;
                w = 3.5;
                h = 1;
                group = "mxtz7y2t2qq12jassf67r1oc901f9a";
              }
              {
                id = "colorPicker";
                enabled = true;
                w = 1;
                h = 1;
                small = false;
                group = "mxtz7y2t2qq12jassf67r1oc901f9a";
              }
              {
                id = "edit";
                enabled = true;
                w = 1;
                h = 1;
                small = true;
                group = "mxtz7y2t2qq12jassf67r1oc901f9a";
              }
              {
                id = "battery";
                enabled = true;
                w = 3.5;
                h = 1;
                col = 3.5;
                row = 5;
              }
              {
                id = "plugin_niriDS";
                enabled = true;
                w = 3.5;
                h = 1;
                col = 3.5;
                row = 6;
              }
            ];
            screenCornersEnabled = true;
            niriLayoutRadiusOverride = -1;
            radiusMode = "scale";
            radiusStrength = 50;
            floatingWindowTitleBars = true;
            settingsWindowLayout = "handle";
            floatingWindowSyncGlobal = true;
            springBounce = 1;
            motionEffect = 3;
            enableRippleEffects = true;
            switchStateIcons = true;
            reduceMotion = false;
            widgetColorMode = "default";
            widgetActiveColor = "primary";
            centeringMode = "geometric";
            workspaceNameIcons = {
            };
            batteryPopoutStyle = "card";
            batteryPopoutPowerStyle = "segments";
            dashCards = [
              {
                id = "clock";
                w = 3;
                h = 1;
                col = 0;
                row = 1;
              }
              {
                id = "weather";
                w = 1;
                h = 1;
                col = 2;
                row = 5;
              }
              {
                id = "notifications";
                w = 3;
                h = 5;
                col = 3;
                row = 1;
              }
              {
                id = "calendar";
                w = 3;
                h = 3;
                col = 0;
                row = 2;
              }
              {
                id = "media";
                w = 3;
                h = 1;
                col = 3;
                row = 0;
              }
              {
                id = "wellbeing";
                w = 2;
                h = 1;
                col = 0;
                row = 5;
              }
              {
                id = "user";
                w = 3;
                h = 1;
                col = 0;
                row = 0;
              }
            ];
            barInsetPaddingSyncAll = false;
            builtInPluginSettings = {
              dms_qr_generator = {
                trigger = "qrg";
              };
              dms_power = {
                trigger = "pw";
              };
              dms_clipboard_search = {
                trigger = "cb";
              };
              dms_settings_search = {
                trigger = "?";
              };
            };
            appDrawerSectionViewModes = {
              apps = "list";
            };
            launcherStyle = "full";
            dankLauncherV2Size = "large";
            dankLauncherV2ShowFooter = true;
            dankLauncherV2ShowAppIcons = true;
            dankLauncherV2BorderEnabled = false;
            sortAppsAlphabetically = true;
            dankLauncherV2IncludeFilesInAll = false;
            launcherUseOverlayLayer = true;
            dankLauncherV2UnloadOnClose = true;
            desktopContextMenu = "auto";
            notificationPopupPosition = 3;
            notificationPopupBodyInvokesAction = true;
            osdVolumeEnabled = true;
            osdAlwaysShowValue = true;
            osdDoNotDisturbEnabled = true;
            osdPowerProfileEnabled = true;
            osdWorkspaceEnabled = false;
            audioShowStreamDevices = false;
            powerMenuGridLayout = true;
            powerActionConfirm = true;
            acMonitorTimeout = 900;
            acLockTimeout = 900;
            acSuspendTimeout = 1800;
            acSuspendBehavior = 2;
            lockBeforeSuspend = true;
            networkPreference = "ethernet";
            useAutoLocation = true;
            clipboardClickToPaste = true;
            clipboardEnterToPaste = true;
            clipboardUseOverlayLayer = true;
            clipboardVisibleEntryActions = [
              "pin"
              "edit"
              "delete"
            ];
            blurredWallpaperLayer = false;
            textRenderType = 0;
            textRenderQuality = 0;
            foregroundLayerTransparency = 1;
            popupTransparency = 1;
            blurForegroundLayers = true;
            m3ElevationEnabled = false;
            iconThemeDark = "System Default";
            blurWallpaperOnOverview = false;
            settingsWindowSidebarTone = "two";
            displayProfileAutoSelect = true;
            displayNameMode = "model";
            keybindsModifierStyle = "windows";
            batteryChargeLimit = 80;
            batteryNotifyLow = true;
            batteryLowNotificationType = 0;
            batteryAutoPowerSaver = true;
            lowerDisplayRefreshRateOnBattery = true;
            acProfileName = "2";
            batteryProfileName = "0";
            controlCenterRows = 0;
            niriLayoutBorderSize = -1;
            niriOverviewLauncherStyle = "full";
            screenCornerRadius = 6;
          };
      };
    };
}
