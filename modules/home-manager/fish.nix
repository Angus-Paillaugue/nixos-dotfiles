{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.fish = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable fish";
    };
  };

  config = lib.mkIf config.fish.enable {
    programs.fish = {
      enable = true;
      shellInit = /* fish */ ''
        set fish_greeting;
        ${lib.optionalString config.starship.enable "${lib.getExe pkgs.starship} init fish | source"}

        function ls
          ${lib.getExe pkgs.eza} --icons --group-directories-first --color=always --classify auto $argv
        end
        function ll
          ${lib.getExe pkgs.eza} -l --icons --group-directories-first --color=always --git $argv
        end
        function la
          ${lib.getExe pkgs.eza} -la --icons --group-directories-first --color=always --git $argv
        end
        function cat
          ${lib.getExe pkgs.bat} --color always ${lib.optionalString config.noctalia.enable "--theme=\"noctalia\""} $argv
        end
      '';
      shellAliases = {
        c = "clear";
        h = "cd ~";
      };
    };
  };
}
