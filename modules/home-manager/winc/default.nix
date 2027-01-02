{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.winc.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Enable Winc editor";
  };

  config = lib.mkIf config.winc.enable {
    home.packages = [ (pkgs.callPackage ./winc.nix { }) ];
  };
}
