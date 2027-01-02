{
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  options = {
    noctalia.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable Noctalia";
    };
  };

  config = lib.mkIf config.noctalia.enable {
    programs.noctalia = {
      enable = true;
      settings = builtins.readFile ./config.toml;
    };
    programs.umbriel.settings.keybinds =
      let
        msg = "spawn noctalia msg ";
      in
      lib.mkIf config.umbriel.enable {
        "Mod" = msg + " panel-toggle launcher";
        "Mod+comma" = msg + " settings-toggle";
        "Mod+I" = msg + " settings-toggle";
        "XF86AudioRaiseVolume" = {
          action = msg + " volume-up";
          allow_when_locked = true;
        };
        "XF86AudioLowerVolume" = {
          action = msg + " volume-down";
          allow_when_locked = true;
        };
        "XF86AudioMute" = {
          action = msg + " volume-mute";
          allow_when_locked = true;
        };
        "XF86MonBrightnessUp" = {
          action = msg + " brightness-up";
          allow_when_locked = true;
        };
        "XF86MonBrightnessDown" = {
          action = msg + " brightness-down";
          allow_when_locked = true;
        };
        "Mod+L" = msg + "session lock";
        "Mod+V" = msg + "panel-toggle clipboard";
        "Print" = msg + "screenshot-region";
      };
  };
}
