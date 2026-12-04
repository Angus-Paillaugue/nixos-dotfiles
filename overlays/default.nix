{ inputs, ... }: {
  # Make the unstable package set available through pkgs.unstablePkgs.
  nixpkgs.overlays = [
    (final: prev: {
      unstablePkgs = import inputs.nixpkgs-unstable {
        system = final.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      };
    })
  ];
}
