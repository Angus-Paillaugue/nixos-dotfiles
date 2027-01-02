{
  pkgs,
  config,
  lib,
  ...
}:
let
  isEnabled = lib.myLib.anyUserEnables [ "hyprland" "enable" ] config;
in
{

  options.hyprland = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable Hyprland";
    };
  };

  config = lib.mkIf isEnabled {
    programs.hyprland = {
      enable = true;
      package = pkgs.unstablePkgs.hyprland;
      portalPackage = pkgs.unstablePkgs.xdg-desktop-portal-hyprland;
    };
  };
}
