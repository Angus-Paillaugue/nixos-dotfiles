{
  pkgs,
  lib,
  config,
  ...
}:
{
  config = lib.mkIf config.hyprland.enable {
    home.file.".local/share/hyprland-stubs".source = "${pkgs.hyprland}/share/hypr/stubs";

    wayland.windowManager.hyprland = {
      enable = true;
      systemd.enable = false;
      configType = "lua";
      settings = { };

      extraConfig = /* lua */ ''
        local code_editor = "${config.desktop.apps.codeEditor}"
        local file_manager = "${config.desktop.apps.fileManager}"

        ${builtins.readFile ./keybinds.lua}
        ${builtins.readFile ./execs.lua}
        ${builtins.readFile ./general.lua}
        ${builtins.readFile ./rules.lua}

        require("monitors")

        ${
          lib.optionalString config.noctalia.enable "require(\"noctalia\").apply_theme()\n"
          + builtins.readFile ../../noctalia/hyprland.lua
        }

        ${lib.optionalString config.serpantium.enable (builtins.readFile ../../serpantium/hyprland.lua)}
      '';
    };
  };
}
