{ config, lib, ...}: {
  config = lib.mkIf config.vscodium.enable {
    programs.vscode.profiles.default.keybindings = [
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
        key = "ctrl+v";
        command = "workbench.action.terminal.paste";
        when = "terminalFocus && terminalHasBeenCreated || terminalFocus && terminalProcessSupported";
      }
      {
        key = "ctrl+shift+v";
        command = "-workbench.action.terminal.paste";
        when = "terminalFocus && terminalHasBeenCreated || terminalFocus && terminalProcessSupported";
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
        key = "ctrl+l";
        command = "-workbench.action.chat.newChat";
        when = "chatIsEnabled && inChat && chatLocation == 'panel'";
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
    ];
  };
}