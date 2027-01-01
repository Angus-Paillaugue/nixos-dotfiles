{ lib, ... }: {
  imports = lib.myLib.listNixRecursively {
    source = ./.;
    omit = [
      ./default.nix
      ./fileManager/luciole.nix
      ./fileManager/nautilus.nix
      ./winc/winc.nix
    ];
  };
}
