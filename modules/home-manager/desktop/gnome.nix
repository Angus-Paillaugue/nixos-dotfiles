{ }: {
  config = lib.mkIf config.gnome.enable {
    services = {
      desktopManager.gnome.enable = true;
      gnome = {
        core-developer-tools.enable = false;
        games.enable = false;
      };
    };
    environment.gnome.excludePackages =
      (with pkgs; [
        gnome-connections
        gnome-photos
        gnome-text-editor
        gnome-tour
      ])
      ++ (with pkgs.gnome; [
        # cheese      # photo booth
        # eog         # image viewer
        epiphany # web browser
        evince      # document viewer
        # file-roller # archive manager
        geary # email client
        # seahorse # password manager
        # simple-scan # document scanner
        totem       # video player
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
      ]);
  };
}
