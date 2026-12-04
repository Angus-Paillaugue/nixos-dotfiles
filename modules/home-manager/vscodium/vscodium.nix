{
  pkgs,
  lib,
  config,
  ...
}:
{
  options = {
    vscodium.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable VsCodium Editor";
    };
  };

  config = lib.mkIf config.vscodium.enable {
    programs.vscode = {
      enable = true;
      package = pkgs.vscode.fhs;
      mutableExtensionsDir = true;
    };
  };
}
