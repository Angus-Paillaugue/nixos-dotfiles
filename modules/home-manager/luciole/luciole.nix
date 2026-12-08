{
  pkgs,
  inputs,
  lib,
  config,
  ...
}:
{
  imports = [ inputs.luciole.homeModules.default ];

  # Require services.gvfs to be enabled (nixos module) for Luciole to work properly.
  options = {
    luciole.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable Luciole file manager";
    };
  };

  config = lib.mkIf config.luciole.enable {
    programs.luciole = {
      enable = true;
      settings = {
        browser = {
          always_show_status_bar = true;
          date_format = "friendly";
          disk_usage_limit = 10000;
          drop_action = "move";
          folder_size_limit = 10000;
          remember_folder_views = true;
          show_hidden = true;
        };
      };
    };

    xdg.portal = {
      extraPortals = [
        inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
      config.hyprland = {
        default = [
          "hyprland"
          "gtk"
        ];
        "org.freedesktop.impl.portal.FileChooser" = [
          "luciole"
          "gtk"
        ];
      };
    };
  };
}
