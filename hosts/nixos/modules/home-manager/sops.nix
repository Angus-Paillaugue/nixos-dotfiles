{ config, ... }: {
  sops.secrets = {
    private_key = {
      sopsFile = ../../../../secrets/laptop/ssh.yml;
      path = "${config.home.homeDirectory}/.ssh/id_ed25519";
    };

    borg_password.sopsFile = ../../../../secrets/laptop/borg.yml;
  };
}
