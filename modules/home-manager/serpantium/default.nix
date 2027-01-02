{
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [
    inputs.serpantinum.homeManagerModules.default
  ];

  options = {
    serpantium.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable Serpantium shell";
    };
  };

  config = lib.mkIf config.serpantium.enable {
    programs.serpantinum = {
      enable = true;
      systemd.enable = true;

      settings = {
        bar = {
          autohide = false;
          autohideTimeout = 1000;
          height = 40;
          modules = {
            left = [
              "workspaces"
            ];
            center = [
              "sysmon"
              "timedate"
              "bat"
              "info"
            ];
            right = [
              "tray"
              "privacy"
              "vol"
              "bt"
              "kb"
              "wifi"
            ];
          };
          opacity = 100;
          position = "left";
          style = "fill";
          time = {
            format = "HH:mm:ss";
          };
          width = 100;
          menuStyle = "button";
          workspacesStyle = "pills";
          mediaStyle = "classic";
          trayStyle = "default";
          timeStyle = "pill";
          weatherStyle = "default";
          sysmonStyle = "wave";
          kbStyle = "button";
          wifiStyle = "text";
          btStyle = "text";
          volStyle = "wave";
          micStyle = "button";
          batStyle = "minimal";
          workspaceCount = 5;
          hideEmptyWorkspaces = false;
          groupColors = {
          };
          distinctPills = false;
          sysmonStats = {
            "0" = "cpu";
            "1" = "ram";
          };
          sysmonLineThickness = 2;
          timeShowDate = true;
          btAccent = "mauve";
          centerByEdges = true;
          btShowIcon = true;
          btShowName = false;
          wifiShowName = false;
          privacyStyle = "button";
        };
        display = {
          monitors = {
            eDP-1 = {
              enabled = false;
              scale = 1;
            };
            HDMI-A-1 = {
              enabled = false;
              temperature = 40;
            };
          };
        };
        dock = {
          apps = [
            {
              comment = "Fast, feature-rich, GPU based terminal";
              desktop_id = "kitty";
              icon = "kitty";
              name = "Kitty";
            }
            {
              comment = "Access and organize files";
              desktop_id = "ski";
              icon = "ski";
              name = "Files";
            }
          ];
          autohide = false;
          autohideTimeout = 1000;
          background = true;
          cascadeScale = false;
          editing = false;
          elementSize = 44;
          enableScrolling = false;
          enabled = false;
          exclusive = false;
          floating = false;
          focusRunning = true;
          hoverScale = 120;
          iconsOnly = false;
          maxElements = 7;
          maxVisibleElements = 7;
          onTop = true;
          overrideBoundsCorrection = false;
          position = "bottom";
          runningScope = "auto";
          scrollingElements = 7;
          showRunningApps = false;
          showRunningIndicators = true;
          smartAutohide = true;
          visibleElements = 7;
        };
        general = {
          autoUpdate = true;
          avatarPath = "";
          language = "en";
          location = {
            ip = "88.183.215.122";
            latitude = 43.19917;
            longitude = 1.01104;
            city = "Martres-Tolosane";
            region = "Occitanie";
            region_code = "OCC";
            country_name = "France";
            country_code = "FR";
            postal = "31260";
            timezone = "Europe/Paris";
            utc_offset = "+0100";
            currency = "EUR";
            languages = "fr-FR,frp,br,co,ca,eu,oc";
            asn = "AS12322";
            org = "Free SAS";
            source = "ipapi.co";
            updated_at = 1796317931;
          };
          muteSfx = false;
          weatherInterval = 200;
          weatherUnit = "metric";
          dailyPing = false;
          sfxVolume = 50;
        };
        idle = {
          actions = {
            dim = {
              command = "";
              enabled = true;
              id = "dim";
              isCustom = false;
              mprisInhibit = true;
              respectInhibitors = true;
              resumeCommand = "";
              timeout = 150;
            };
            dpms = {
              command = "";
              enabled = true;
              id = "dpms";
              isCustom = false;
              mprisInhibit = true;
              respectInhibitors = true;
              resumeCommand = "";
              timeout = 450;
            };
            lock = {
              command = "";
              enabled = true;
              id = "lock";
              isCustom = false;
              mprisInhibit = true;
              respectInhibitors = true;
              resumeCommand = "";
              timeout = 300;
            };
            suspend = {
              command = "";
              enabled = true;
              id = "suspend";
              isCustom = false;
              mprisInhibit = true;
              respectInhibitors = true;
              resumeCommand = "";
              timeout = 600;
            };
          };
          enabled = false;
          lockOnSleep = false;
          manualInhibit = false;
          caffeineStartTime = 0;
          caffeineEndTime = 0;
        };
        inputs = {
        };
        launcher = {
          position = "left";
        };
        notifications = {
          dnd = false;
          position = "top right";
          sound = true;
          defaultStyle = "material";
          updateStyle = "material";
          screenshotStyle = "material";
          weatherStyle = "material";
          batteryStyle = "classic";
        };
        osd = {
          showKeyboardLayout = true;
        };
        syspanel = {
          clipExpandProgress = 0;
          clipExpanded = false;
          clipState = 1;
        };
        theme = {
          activePreset = "Matugen";
          borderRadius = 10;
          colors = {
          };
          fontFamily = "JetBrains Mono";
          matugen = true;
          mode = "dark";
          christmasDecorations = false;
          blurBackground = false;
          blurStyle = "blur";
          apps = [
            "bat"
            "btop"
            "cava"
            "fastfetch"
            "fish"
            "gtk"
            "kitty"
            "obsidian"
            "qt"
            "starship"
          ];
        };
        wallpaperDir = "/home/angus/Pictures/Wallpapers";
        widgets = {
        };
        wallpaperPicker = {
          style = "grid";
        };
        wallpaperTransition = {
          mode = "custom";
          pool = [
            "wave"
          ];
          effects = {
            fade = {
              duration = 1000;
            };
            wipe = {
              duration = 1600;
              orientation = "random";
            };
            circle = {
              duration = 1600;
              origin = "random";
            };
            swipe = {
              duration = 1600;
              direction = "random";
            };
            paint = {
              duration = 2400;
            };
            wave = {
              duration = 1800;
              direction = "random";
            };
            blinds = {
              duration = 1600;
              orientation = "random";
            };
            clock = {
              duration = 1800;
              origin = "center";
            };
            hex = {
              duration = 2000;
              size = 80;
            };
            ink = {
              duration = 3000;
            };
          };
        };
        weatherAlerts = {
          enabled = false;
        };
      };
    };

    programs.umbriel.settings.keybinds =
      let
        cli = "spawn serpantium ";
        msg = cli + "msg ";
      in
      lib.mkIf config.umbriel.enable {
        "Mod" = msg + " toggle launcher";
        "Mod+comma" = msg + " toggle settings";
        "Mod+I" = msg + " toggle settings";
        "XF86AudioRaiseVolume" = {
          action = cli + " volume raise";
          allow_when_locked = true;
        };
        "XF86AudioLowerVolume" = {
          action = cli + " volume lower";
          allow_when_locked = true;
        };
        "XF86AudioMute" = {
          action = cli + " volume mute-toggle";
          allow_when_locked = true;
        };
        "XF86MonBrightnessUp" = {
          action = cli + " brightness raise";
          allow_when_locked = true;
        };
        "XF86MonBrightnessDown" = {
          action = cli + " brightness lower";
          allow_when_locked = true;
        };
        "Mod+L" = cli + "lock";
        "Mod+V" = msg + "toggle clipboard";
        "Print" = cli + "screenshot";
      };
  };
}
