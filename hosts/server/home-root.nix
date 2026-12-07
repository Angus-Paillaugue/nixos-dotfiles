{
  ...
}:

{
  home.username = "root";
  home.homeDirectory = "/root";
  home.stateVersion = "25.11";

  imports = [
    ../../modules/home-manager
  ];

  home.file.".hushlogin".text = "";

  # Modules
  fastfetch.enable = true;
  kitty.enable = true; # I do not use kitty ON the server but when I ssh into it, it needs to be installed for terminfo to be present to the target
  starship.enable = true;
  gh.enable = true;

  programs.git = {
    enable = true;
    settings.user = {
      name = "Angus-Paillaugue";
      email = "angus@paillaugue.fr";
    };
    settings = {
      init.defaultBranch = "main";
    };
  };

  programs.home-manager.enable = true;
}
