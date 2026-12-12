{ config, lib, ... }:
let
  keybindings = [
    {
      key = "ctrl+backspace";
      command = "-deleteWordLeft";
      when = "textInputFocus && !editorReadonly";
    }
    {
      key = "alt+right";
      command = "cursorLineEnd";
    }
    {
      key = "alt+left";
      command = "cursorLineStart";
    }
    {
      key = "ctrl+shift+v";
      command = "workbench.action.terminal.paste";
      when = "terminalFocus";
    }
    {
      key = "ctrl+shift+c";
      command = "workbench.action.terminal.copySelection";
      when = "terminalFocus";
    }
    {
      key = "ctrl+t";
      command = "-workbench.action.showAllSymbols";
    }
    {
      key = "alt+x";
      command = "highlight-matching-tag.jumpToMatchingTag";
    }
    {
      key = "ctrl+alt+x";
      command = "highlight-matching-tag.selectPair";
    }
    {
      key = "ctrl+left";
      command = "cursorWordPartLeft";
    }
    {
      key = "ctrl+shift+left";
      command = "cursorWordPartLeftSelect";
    }
    {
      key = "ctrl+right";
      command = "cursorWordPartRight";
    }
    {
      key = "ctrl+shift+right";
      command = "cursorWordPartRightSelect";
    }
    {
      key = "ctrl+alt+n";
      command = "explorer.newFolder";
    }
    {
      key = "ctrl+n";
      command = "explorer.newFile";
    }
  ];
in
{
  config = lib.mkIf config.vscode.enable {
    programs = {
      vscode.profiles.default.keybindings = keybindings;
      vscodium.profiles.default.keybindings = keybindings;
    };
  };
}
