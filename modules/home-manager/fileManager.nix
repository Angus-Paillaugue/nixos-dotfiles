{
  lib,
  config,
  inputs,
  pkgs,
  ...
}:
{
  imports = [ inputs.luciole.homeModules.default ];

  options = {
    file_manager = lib.mkOption {
      type = lib.types.enum [
        "nautilus"
        "luciole"
      ];
      default = "nautilus";
      description = "Which file manager to use. Luciole requires services.gvfs to be enabled (nixos module) for it to work properly.";
    };
  };

  config = {
    programs.luciole = lib.mkIf (config.file_manager == "luciole") {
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
    xdg.portal = lib.mkIf (config.file_manager == "luciole") {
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

    home.packages = with pkgs; lib.mkIf (config.file_manager == "nautilus") [
      nautilus
    ];
  };

}
