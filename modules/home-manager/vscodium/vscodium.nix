{
  pkgs,
  lib,
  config,
  ...
}:
let
  userSettings = import ./settings.nix;
  keybindings = import ./keybindings.nix;
  commonExtensions =
    (with pkgs.vscode-extensions; [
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
    ])
    # These aren't in nixpkgs; build their pinned Open VSX VSIXs as regular Nix extensions.
    ++ [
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
      (pkgs.vscode-utils.buildVscodeMarketplaceExtension {
        mktplcRef = {
          publisher = "Noctalia";
          name = "noctaliatheme";
          version = "0.0.5";
        };
        vsix = pkgs.fetchurl {
          url = "https://open-vsx.org/api/Noctalia/noctaliatheme/0.0.5/file/Noctalia.noctaliatheme-0.0.5.vsix";
          hash = "sha256-aTSk3yYkBw5GrD0CbRL2wo3SlBffzBTDe1pZoZa1URQ=";
        };
      })
    ];
in
{
  options = {
    vscodium.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable VsCodium Editor";
    };
  };

  config = lib.mkIf config.vscodium.enable {
    programs.vscode = {
      enable = true;
      package = pkgs.vscode.fhs;
      profiles = {
        default = import ./profiles/default.nix {
          inherit
            pkgs
            userSettings
            keybindings
            commonExtensions
            ;
        };
        svelte = import ./profiles/svelte.nix {
          inherit
            pkgs
            userSettings
            keybindings
            commonExtensions
            ;
        };
        python = import ./profiles/python.nix {
          inherit
            pkgs
            userSettings
            keybindings
            commonExtensions
            ;
        };
        nix = import ./profiles/nix.nix {
          inherit
            pkgs
            userSettings
            keybindings
            commonExtensions
            ;
        };
      };
    };
  };
}
