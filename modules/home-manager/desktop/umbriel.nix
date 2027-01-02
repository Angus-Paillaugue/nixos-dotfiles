{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  imports = [ inputs.umbriel.homeModules.default ];

  config = lib.mkIf config.umbriel.enable {
    programs.umbriel = {
      enable = true;
      settings = {
        include.optional.files =
          if config.noctalia.enable then
            [ "${config.home.homeDirectory}/.config/umbriel/noctalia.toml" ]
          else
            [ ];

        general = {
          autostart = if config.noctalia.enable then [ "noctalia" ] else [ ];
          focus_on_activate = true;
          mod_key = "Super";
          show_cheatsheet = false;
        };

        appearance = {
          border_width = 1;
          corner_radius = 18;
          blur = {
            enabled = true;
            brightness = 1.0;
            optimized = true;
            radius = 10;
            passes = 3;
            contrast = 1.0;
            noise = 0.04;
          };
          shadow = {
            enabled = true;
            softness = 30;
            offset_x = 0;
            offset_y = 2;
          };
        };

        input = {
          keyboard = {
            layout = "us,fr";
            numlock_toggle = true;
            repeat_delay = 250;
            repeat_rate = 35;
          };
          focus.follows_mouse = "sloppy";
          touchpad = {
            natural_scroll = true;
            disable_while_typing = true;
            click_method = "clickfinger";
            scroll_factor = 0.5;
          };
          tiled_edge_resize = true;
          client_window_drag = true;
        };

        output = lib.genAttrs [ "eDP-1" "HDMI-A-1" ] (_: {
          cyclic_workspaces = true;
          # workspace_axis = "horizontal";
        });

        layout = {
          mode = "dwindle";
          gap = 8;
          extent_presets = [
            0.333
            0.5
            0.667
          ];
          new_floating_placement = "center";
          dwindle = {
            preserve_split = true;
            new_toward_cursor = false;
          };
        };

        animation = {
          beziers = {
            easeOutQuint = [
              0.23
              1
              0.32
              1
            ];
          };
          workspaces = {
            curve = "easeOutQuint";
            duration_ms = 200;
          };
        };

        workspaces.skip_empty = true;

        # This replaces the original lid-monitor.sh watcher with Umbriel's
        # built-in lid events. Replace eDP-1 with the connector from `umbriel outputs`.
        events = {
          lid_close = "umbriel msg output-disable eDP-1";
          lid_open = "umbriel msg output-enable eDP-1";
        };

        keybinds = {
          # Close / safety
          "Mod+Q" = {
            action = "window-close";
            repeat = false;
          };

          # Directional focus and window movement
          "Mod+Left" = "window-focus-left";
          "Mod+Right" = "window-focus-right";
          "Mod+Up" = "window-focus-up";
          "Mod+Down" = "window-focus-down";
          "Mod+Alt+Left" = "window-move-left";
          "Mod+Alt+Right" = "window-move-right";
          "Mod+Alt+Up" = "window-move-up";
          "Mod+Alt+Down" = "window-move-down";

          # Dwindle split toggle
          "Mod+J" = "layout-toggle-split";

          # Floating / fullscreen
          "Mod+F1" = {
            action = "window-toggle-floating";
            repeat = false;
          };
          "Mod+F" = {
            action = "window-toggle-fullscreen";
            repeat = false;
          };

          # Keyboard layout
          "Mod+Space" = {
            action = "keyboard-layout-next";
          };

          # Workspace slots are positional and local to the focused output.
          # This is not identical to the source config's global groups of ten.
          "Mod+1" = "workspace-switch --index 1";
          "Mod+2" = "workspace-switch --index 2";
          "Mod+3" = "workspace-switch --index 3";
          "Mod+4" = "workspace-switch --index 4";
          "Mod+5" = "workspace-switch --index 5";
          "Mod+6" = "workspace-switch --index 6";
          "Mod+7" = "workspace-switch --index 7";
          "Mod+8" = "workspace-switch --index 8";
          "Mod+9" = "workspace-switch --index 9";
          "Mod+0" = "workspace-switch --index 10";

          "Mod+Shift+1" = "window-move-to-workspace --index 1";
          "Mod+Shift+2" = "window-move-to-workspace --index 2";
          "Mod+Shift+3" = "window-move-to-workspace --index 3";
          "Mod+Shift+4" = "window-move-to-workspace --index 4";
          "Mod+Shift+5" = "window-move-to-workspace --index 5";
          "Mod+Shift+6" = "window-move-to-workspace --index 6";
          "Mod+Shift+7" = "window-move-to-workspace --index 7";
          "Mod+Shift+8" = "window-move-to-workspace --index 8";
          "Mod+Shift+9" = "window-move-to-workspace --index 9";
          "Mod+Shift+0" = "window-move-to-workspace --index 10";

          # Relative workspace navigation and moving windows to adjacent workspaces
          "Ctrl+Mod+Left" = "workspace-previous";
          "Ctrl+Mod+Right" = "workspace-next";
          "Mod+Page_Down" = "workspace-next";
          "Mod+Page_Up" = "workspace-previous";
          "Mod+Shift+Page_Down" = "window-move-to-workspace-next";
          "Mod+Shift+Page_Up" = "window-move-to-workspace-previous";
          "Mod+Alt+Page_Down" = "window-move-to-workspace-next";
          "Mod+Alt+Page_Up" = "window-move-to-workspace-previous";
          "Ctrl+Mod+Shift+Right" = "window-move-to-workspace-next";
          "Ctrl+Mod+Shift+Left" = "window-move-to-workspace-previous";

          # Preserve the source behavior: Alt+Tab changes workspaces, not windows.
          "Alt+Tab" = "workspace-next";
          "Alt+Shift+Tab" = "workspace-previous";

          # Wheel navigation
          "Mod+WheelUp" = "workspace-previous";
          "Mod+WheelDown" = "workspace-next";
          "Ctrl+Mod+WheelUp" = "workspace-previous";
          "Ctrl+Mod+WheelDown" = "workspace-next";
          "Mod+Shift+WheelUp" = "window-move-to-workspace-previous";
          "Mod+Shift+WheelDown" = "window-move-to-workspace-next";

          # Applications
          "Mod+T" = {
            action = "spawn kitty -1";
            repeat = false;
          };
          "Mod+Z" = {
            action = "spawn zen-beta";
            repeat = false;
          };
          "Mod+C" = {
            action = "spawn ${config.desktop.apps.codeEditor}";
            repeat = false;
          };
          "Mod+O" = {
            action = "spawn obsidian";
            repeat = false;
          };
          "Ctrl+Shift+Escape" = {
            action = "spawn kitty -1 fish -c btop";
            repeat = false;
          };
        }
        // lib.optionalAttrs (config ? file_manager) {
          "Mod+E" = {
            action = "spawn ${config.desktop.apps.fileManager}";
            repeat = false;
          };
        };

        window_rule = [
          {
            opacity = 0.8;
            blur = true;
          }
          {
            match = {
              app_id = "^md[.]obsidian[.]Obsidian$";
              title = ".*Settings.*";
            };
            default_floating = true;
            default_position = {
              x = 0;
              y = 0;
              anchor = "center";
            };
          }
        ];
      };
    };
  };
}
