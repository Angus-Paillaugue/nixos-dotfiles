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
      eamodio.gitlens
      grapecity.gc-excelviewer
      kamikillerto.vscode-colorize
      mikestead.dotenv
      ms-azuretools.vscode-containers
      ms-python.debugpy
      ms-python.isort
      ms-python.python
      ms-python.vscode-pylance
      ms-python.vscode-python-envs
      ms-toolsai.jupyter
      ms-toolsai.jupyter-keymap
      ms-toolsai.jupyter-renderers
      ms-toolsai.vscode-jupyter-cell-tags
      ms-toolsai.vscode-jupyter-slideshow
      ms-vscode.makefile-tools
      pranaygp.vscode-css-peek
      stylelint.vscode-stylelint
      tamasfe.even-better-toml
      twxs.cmake
    ]);
}
