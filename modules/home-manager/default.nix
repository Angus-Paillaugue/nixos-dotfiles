{ lib, ... }: {
  imports = lib.myLib.listNixRecursively {
    source = ./.;
    omit = [
      ./default.nix
      ./vscodium/keybindings.nix
      ./vscodium/settings.nix
      ./vscodium/profiles/default.nix
      ./vscodium/profiles/nix.nix
      ./vscodium/profiles/python.nix
      ./vscodium/profiles/svelte.nix
    ];
  };
}
