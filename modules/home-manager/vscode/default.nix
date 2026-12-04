{
  pkgs,
  lib,
  config,
  ...
}:
{
  options = {
    vscode = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Enable vscode Editor";
      };
      flavor = lib.mkOption {
        type = lib.types.enum [
          "vscode"
          "vscodium"
        ];
        default = "vscode";
        description = "Choose vscode flavor: vscode or vscodium";
      };
    };
  };

  config = lib.mkIf config.vscode.enable {
    programs = {
      vscode = lib.mkIf (config.vscode.flavor == "vscode") {
        enable = true;
        package = pkgs.vscode.fhs;
        mutableExtensionsDir = true;
      };
      vscodium = lib.mkIf (config.vscode.flavor == "vscodium") {
        enable = true;
        package = pkgs.unstablePkgs.vscodium.fhs;
        mutableExtensionsDir = true;
      };
    };
  };
}
