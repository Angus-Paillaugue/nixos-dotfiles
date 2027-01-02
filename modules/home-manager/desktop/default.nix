{
  config,
  lib,
  pkgs,
  ...
}:
let
  codeEditor =
    if config.vscode.enable then
      if config.vscode.flavor == "vscode" then "${pkgs.vscode}/bin/code" else "${pkgs.unstablePkgs.vscodium.fhs}/bin/code"
    else if config.zed.enable then
      "${pkgs.zed-editor}/bin/zed"
    else
      "code";

  fileManager = if config.file_manager == "luciole" then "luciole" else "nautilus";
in
{

  options = {
    hyprland.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable Hyprland";
    };
    umbriel.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable Umbriel";
    };
    gnome.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable GNOME";
    };
    desktop.apps = {
      codeEditor = lib.mkOption {
        visible = false;
        type = lib.types.str;
        default = codeEditor;
      };
      fileManager = lib.mkOption {
        visible = false;
        type = lib.types.str;
        default = fileManager;
      };
    };
  };

  config = {
    home.pointerCursor = {
      gtk.enable = true;
      enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 16;
    };
  };
}
