{
  pkgs,
  lib,
  config,
  ...
}:
let
  extensions = with pkgs.vscode-extensions; [
    aaron-bond.better-comments
    astro-build.astro-vscode
    bierner.comment-tagged-templates
    bierner.github-markdown-preview
    bierner.markdown-checkbox
    bierner.markdown-emoji
    bierner.markdown-footnotes
    bierner.markdown-mermaid
    bierner.markdown-preview-github-styles
    bradlc.vscode-tailwindcss
    christian-kohler.npm-intellisense
    christian-kohler.path-intellisense
    codezombiech.gitignore
    cweijan.dbclient-jdbc
    dbaeumer.vscode-eslint
    denoland.vscode-deno
    docker.docker
    ecmel.vscode-html-css
    editorconfig.editorconfig
    esbenp.prettier-vscode
    firefox-devtools.vscode-firefox-debug
    formulahendry.auto-close-tag
    formulahendry.auto-rename-tag
    formulahendry.code-runner
    github.vscode-github-actions
    github.vscode-pull-request-github
    grapecity.gc-excelviewer
    ibm.output-colorizer
    jnoortheen.nix-ide
    jock.svg
    kamikillerto.vscode-colorize
    lokalise.i18n-ally
    mads-hartmann.bash-ide-vscode
    mechatroner.rainbow-csv
    meganrogge.template-string-converter
    mikestead.dotenv
    ms-azuretools.vscode-containers
    ms-azuretools.vscode-docker
    ms-ceintl.vscode-language-pack-fr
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
    ms-vscode-remote.remote-containers
    ms-vscode-remote.remote-ssh
    ms-vscode-remote.remote-ssh-edit
    ms-vscode-remote.vscode-remote-extensionpack
    ms-vscode.cmake-tools
    ms-vscode.live-server
    ms-vscode.makefile-tools
    ms-vscode.remote-explorer
    nhoizey.gremlins
    pranaygp.vscode-css-peek
    redhat.java
    redhat.vscode-xml
    redhat.vscode-yaml
    shd101wyy.markdown-preview-enhanced
    streetsidesoftware.code-spell-checker
    streetsidesoftware.code-spell-checker-french
    stylelint.vscode-stylelint
    svelte.svelte-vscode
    tamasfe.even-better-toml
    tekumara.typos-vscode
    tomoki1207.pdf
    twxs.cmake
    usernamehw.errorlens
    vincaslt.highlight-matching-tag
    vitest.explorer
    vscjava.vscode-java-pack
    wix.vscode-import-cost
    yoavbls.pretty-ts-errors
    yzhang.markdown-all-in-one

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
in
{
  config = lib.mkIf config.vscode.enable {
    programs = {
      vscode.profiles.default.extensions = extensions;
      vscodium.profiles.default.extensions = extensions;
    };
  };
}
