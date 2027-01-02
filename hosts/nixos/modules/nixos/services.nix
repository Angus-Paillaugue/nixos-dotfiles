{
  services = {
    power-profiles-daemon.enable = true;
    upower.enable = true;

    xserver = {
      enable = true;
      # Configure keymap in X11
      xkb = {
        layout = "us";
        variant = "";
      };
    };

    # Enable CUPS to print documents.
    printing.enable = true;
    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
    };
    # Enable sound with pipewire.
    pulseaudio.enable = false;

    qemuGuest.enable = true;
    spice-vdagentd.enable = true;
    gvfs.enable = true;
  };
}
