{ ... }:
{
  sops.age = {
    keyFile = "/var/lib/sops-nix/key.txt";
    generateKey = false;
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/sops-nix 0700 root root - -"
    "z /var/lib/sops-nix/key.txt 0400 root root - -"
  ];
}
