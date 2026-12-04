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
      docker.docker
      ecmel.vscode-html-css
      grapecity.gc-excelviewer
      kamikillerto.vscode-colorize
      lokalise.i18n-ally
      meganrogge.template-string-converter
      mikestead.dotenv
      ms-vscode-remote.remote-ssh
      ms-vscode-remote.remote-ssh-edit
      ms-vscode-remote.vscode-remote-extensionpack
      ms-vscode.cmake-tools
      ms-vscode.makefile-tools
      ms-vscode.remote-explorer
      pranaygp.vscode-css-peek
      redhat.java
      redhat.vscode-xml
      stylelint.vscode-stylelint
      tamasfe.even-better-toml
      vincaslt.highlight-matching-tag
      vscjava.vscode-java-pack
      wix.vscode-import-cost
      yoavbls.pretty-ts-errors
    ]);
}
