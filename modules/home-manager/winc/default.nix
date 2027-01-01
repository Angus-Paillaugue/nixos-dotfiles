{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.winc.enable = lib.mkEnableOption "Winc editor";

  config = lib.mkIf config.winc.enable {
    home.packages = [ (pkgs.callPackage ./winc.nix { }) ];
  };
}
