{
  pkgs,
  lib,
  config,
  ...
}:
{
  config = lib.mkIf config.vscodium.enable {
    programs.vscode.profiles.default.extensions = with pkgs.vscode-extensions; [
      aaron-bond.better-comments
      bierner.github-markdown-preview
      bierner.markdown-checkbox
      bierner.markdown-emoji
      bierner.markdown-footnotes
      bierner.markdown-mermaid
      bierner.markdown-preview-github-styles
      codezombiech.gitignore
      editorconfig.editorconfig
      esbenp.prettier-vscode
      github.github-vscode-theme
      github.vscode-github-actions
      github.vscode-pull-request-github
      ibm.output-colorizer
      jock.svg
      mads-hartmann.bash-ide-vscode
      mechatroner.rainbow-csv
      ms-ceintl.vscode-language-pack-fr
      nhoizey.gremlins
      redhat.vscode-yaml
      shd101wyy.markdown-preview-enhanced
      streetsidesoftware.code-spell-checker
      streetsidesoftware.code-spell-checker-french
      tomoki1207.pdf
      usernamehw.errorlens
      yzhang.markdown-all-in-one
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
      eamodio.gitlens
      jnoortheen.nix-ide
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
      twxs.cmake
      astro-build.astro-vscode
      bradlc.vscode-tailwindcss
      christian-kohler.npm-intellisense
      cweijan.dbclient-jdbc
      dbaeumer.vscode-eslint
      denoland.vscode-deno
      firefox-devtools.vscode-firefox-debug
      formulahendry.auto-close-tag
      formulahendry.auto-rename-tag
      formulahendry.code-runner
      ms-azuretools.vscode-docker
      ms-vscode-remote.remote-containers
      ms-vscode.live-server
      svelte.svelte-vscode
      tekumara.typos-vscode
      vitest.explorer

      (pkgs.vscode-utils.buildVscodeMarketplaceExtension {
        mktplcRef = {
          publisher = "chadalen";
          name = "vscode-jetbrains-icon-theme";
          version = "2.40.0";
        };
        vsix = pkgs.fetchurl {
          url = "https://open-vsx.org/api/chadalen/vscode-jetbrains-icon-theme/2.40.0/file/chadalen.vscode-jetbrains-icon-theme-2.40.0.vsix";
          hash = "sha256-WIeQDho7TvSdUq7GsgqKzV3t4xfj3t723WnhI1KLYa0=";
        };
      })
    ];
  };
}
