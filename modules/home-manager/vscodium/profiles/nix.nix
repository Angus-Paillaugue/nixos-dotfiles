{
  pkgs,
  userSettings,
  keybindings,
  commonExtensions,
}:
{
  inherit userSettings keybindings;
  extensions =
    commonExtensions
    ++ (with pkgs.vscode-extensions; [
      bierner.comment-tagged-templates
      christian-kohler.path-intellisense
      eamodio.gitlens
      jnoortheen.nix-ide
      ms-vscode-remote.remote-ssh
      ms-vscode-remote.remote-ssh-edit
      ms-vscode-remote.vscode-remote-extensionpack
      ms-vscode.makefile-tools
      ms-vscode.remote-explorer
      redhat.vscode-xml
      vincaslt.highlight-matching-tag
    ]);
}
