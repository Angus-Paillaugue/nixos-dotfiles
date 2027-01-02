{
  pkgs,
  config,
  lib,
  inputs,
  ...
}:
let
  isEnabled = name: (lib.myLib.anyUserEnables [ name "enable" ] config);
in
{
  imports = [ inputs.umbriel.nixosModules.default ];

  options.gnome.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Enable GNOME";
  };

  config = {
    programs.hyprland = lib.mkIf (isEnabled "hyprland") {
      enable = true;
      package = pkgs.unstablePkgs.hyprland;
      portalPackage = pkgs.unstablePkgs.xdg-desktop-portal-hyprland;
    };

    programs.umbriel.enable = (isEnabled "umbriel");

    # Since gnome is only system-wide, we do not need to check if it's enabled with `isEnabled`
    services.desktopManager.gnome.enable = config.gnome.enable;

    environment.gnome.excludePackages = (lib.mkIf config.gnome.enable) (
      with pkgs;
      [
        gnome-connections
        gnome-text-editor
        gnome-tour
        epiphany # web browser
        evince # document viewer
        geary # email client
        totem # video player
        yelp # help viewer
        gnome-calculator
        gnome-calendar
        gnome-characters
        gnome-clocks
        gnome-contacts
        # gnome-disk-utility
        # gnome-font-viewer
        # gnome-logs
        gnome-maps
        gnome-music
        # gnome-screenshot
        # gnome-system-monitor
        gnome-weather
      ]
    );
  };

}
