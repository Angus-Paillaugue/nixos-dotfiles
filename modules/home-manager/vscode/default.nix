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
        package = pkgs.symlinkJoin {
          name = "vscode-with-openssl";
          paths = [ pkgs.vscode ];
          buildInputs = [ pkgs.makeWrapper ];
          meta = pkgs.vscode.meta // {
            mainProgram = "code";
          };
          postBuild = ''
            wrapProgram $out/bin/code \
              --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pkgs.openssl.out ]}
          '';
        };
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
