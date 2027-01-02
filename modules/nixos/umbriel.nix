{
  inputs,
  lib,
  config,
  ...
}:
let
  isEnabled = lib.myLib.anyUserEnables [ "umbriel" "enable" ] config;
in
{
  imports = [ inputs.umbriel.nixosModules.default ];

  options.umbriel = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable Umbriel";
    };
  };

  config = lib.mkIf isEnabled {
    programs.umbriel.enable = true;
  };
}
