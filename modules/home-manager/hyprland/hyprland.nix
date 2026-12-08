{
  pkgs,
  lib,
  config,
  ...
}:
{
  options = {
    hyprland.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable Hyprland";
    };
  };

  config = lib.mkIf config.hyprland.enable {
    home = {
      pointerCursor = {
        gtk.enable = true;
        enable = true;
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Classic";
        size = 16;
      };

      # Trick to expose lua stubs directly
      file.".local/share/hyprland-stubs".source = "${pkgs.hyprland}/share/hypr/stubs";
    };

    wayland.windowManager.hyprland = {
      enable = true;
      systemd.enable = false;
      configType = "lua";
      settings = { };

      extraConfig = /* lua */ ''
        local code_editor = "${
          if config.vscode.enable then
            if config.vscode.flavor == "vscode" then
              "${pkgs.vscode}/bin/code"
            else
              "${pkgs.unstablePkgs.vscodium.fhs}/bin/code"
          else if config.zed.enable then
            "${pkgs.zed-editor}/bin/zed"
          else
            "code"
        }"
        local file_manager = "${if config.file_manager == "luciole" then "luciole" else "nautilus"}"

        ${builtins.readFile ./keybinds.lua}
        ${builtins.readFile ./execs.lua}
        ${builtins.readFile ./general.lua}
        ${builtins.readFile ./rules.lua}

        require("monitors")

        ${
          lib.optionalString config.noctalia.enable "require(\"noctalia\").apply_theme()\n"
          + builtins.readFile ../noctalia/hyprland.lua
        }

        ${lib.optionalString config.serpantium.enable (builtins.readFile ../serpantium/hyprland.lua)}
      '';
    };
  };
}
