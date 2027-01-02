{ config, lib, ... }:
let
  font = "JetBrainsMono Nerd Font";
  settings = {
    "[css]" = {
      "editor.defaultFormatter" = "vscode.css-language-features";
    };
    "[java]" = {
      "editor.defaultFormatter" = "redhat.java";
    };
    "[markdown]" = {
      "editor.defaultFormatter" = "yzhang.markdown-all-in-one";
    };
    "[python]" = {
      "editor.formatOnType" = true;
      "editor.defaultFormatter" = "ms-python.black-formatter";
      "editor.codeActionsOnSave" = {
        "source.organizeImports.ruff" = "explicit";
      };
    };
    "[svelte]" = {
      "editor.defaultFormatter" = "esbenp.prettier-vscode";
    };
    "[shellscript]" = {
      "editor.defaultFormatter" = "mads-hartmann.bash-ide-vscode";
    };
    "[yaml]" = {
      "editor.defaultFormatter" = "redhat.vscode-yaml";
    };
    "[dockercompose]" = {
      "editor.insertSpaces" = true;
      "editor.tabSize" = 2;
      "editor.autoIndent" = "advanced";
      "editor.quickSuggestions" = {
        other = true;
        comments = false;
        strings = true;
      };
      "editor.defaultFormatter" = "redhat.vscode-yaml";
    };
    "[nix]" = {
      "editor.defaultFormatter" = "jnoortheen.nix-ide";
    };
    "[toml]" = {
      "editor.defaultFormatter" = "tamasfe.even-better-toml";
    };
    "console-ninja.featureSet" = "Community";
    "cSpell.language" = "en,fr,en-GB,en-US,fr-FR";
    "css.lint.unknownAtRules" = "ignore";

    "debug.console.fontFamily" = font;
    "errorLens.fontFamily" = font;
    "notebook.output.fontFamily" = font;
    "scm.inputFontFamily" = font;
    "terminal.integrated.fontFamily" = font;
    "editor.codeLensFontFamily" = font;
    "editor.fontFamily" = font;
    "editor.inlayHints.fontFamily" = font;

    "editor.fontSize" = 16;
    "editor.fontLigatures" = true;
    "editor.fontWeight" = "400";
    "editor.tabSize" = 2;
    "editor.wordWrap" = "on";

    "editor.accessibilitySupport" = "off";
    "editor.cursorBlinking" = "smooth";
    "editor.cursorSmoothCaretAnimation" = "on";
    "editor.cursorWidth" = 2;
    "editor.defaultFormatter" = "esbenp.prettier-vscode";
    "editor.formatOnPaste" = false;
    "editor.formatOnSave" = true;
    "editor.formatOnSaveMode" = "modifications";
    "editor.glyphMargin" = false;
    "editor.guides.bracketPairs" = "active";
    "editor.guides.indentation" = true;
    "editor.minimap.maxColumn" = 1;
    "editor.minimap.renderCharacters" = false;
    "editor.mouseWheelZoom" = false;
    "editor.occurrencesHighlight" = "off";
    "editor.smoothScrolling" = true;
    "editor.stickyScroll.enabled" = true;
    "errorLens.enabledDiagnosticLevels" = [
      "error"
      "warning"
    ];
    "explorer.compactFolders" = false;
    "explorer.confirmDelete" = false;
    "explorer.confirmDragAndDrop" = false;
    "explorer.confirmPasteNative" = false;
    "files.autoSave" = "afterDelay";
    "files.insertFinalNewline" = true;
    "files.trimFinalNewlines" = true;
    "files.trimTrailingWhitespace" = true;
    "git.autofetch" = true;
    "git.confirmSync" = false;
    "git.enableSmartCommit" = true;
    "git.ignoreRebaseWarning" = true;
    "git.mergeEditor" = true;
    "highlight-matching-tag.styles" = {
      closing = {
        name = {
          highlight = "#45858864";
        };
      };
      opening = {
        name = {
          highlight = "#45858864";
        };
      };
    };
    "i18n-ally.displayLanguage" = "en";
    "i18n-ally.enabledFrameworks" = [
      "svelte"
    ];
    "markdown-preview-enhanced.codeBlockTheme" = "github.css";
    "markdown.extension.print.theme" = "dark";
    "markdown.extension.toc.orderedList" = true;
    "markdown.validate.enabled" = true;
    "notebook.cellToolbarLocation" = {
      default = "right";
      jupyter-notebook = "left";
    };
    "notebook.compactView" = false;
    "prettier.requireConfig" = true;
    "prettier.singleQuote" = true;
    "security.workspace.trust.untrustedFiles" = "open";
    "svelte.enable-ts-plugin" = true;
    "svelte.plugin.svelte.format.config.singleQuote" = true;
    "svg.preview.mode" = "svg";
    "template-string-converter.validLanguages" = [
      "svelte"
      "typescript"
      "javascript"
      "typescriptreact"
      "javascriptreact"
      "html"
      "handlebars"
    ];
    "terminal.integrated.cursorStyle" = "line";
    "terminal.integrated.cursorWidth" = 2;
    "terminal.integrated.defaultProfile.linux" = "fish";
    "terminal.integrated.env.linux" = {
      GTK_PATH = null;
      GIO_MODULE_DIR = null;
    };
    "terminal.integrated.env.windows" = {
    };
    "terminal.integrated.fontSize" = 16;
    "terminal.integrated.ignoreBracketedPasteMode" = true;
    "terminal.integrated.profiles.linux" = {
      bash = {
        icon = "terminal-bash";
        path = "bash";
      };
      fish = {
        path = "fish";
      };
      zsh = {
        path = "zsh";
      };
    };
    "terminal.integrated.scrollback" = 10000;
    "terminal.integrated.smoothScrolling" = true;
    "update.mode" = "default";
    "window.customMenuBarAltFocus" = false;
    "window.enableMenuBarMnemonics" = false;
    "window.restoreWindows" = "preserve";
    "workbench.activityBar.location" = "top";
    "workbench.editor.closeEmptyGroups" = false;
    "workbench.editor.labelFormat" = "short";
    "workbench.editor.untitled.labelFormat" = "name";
    "workbench.editor.wrapTabs" = true;
    "workbench.list.smoothScrolling" = true;
    "workbench.panel.defaultLocation" = "right";
    "workbench.startupEditor" = "none";
    "workbench.tree.enableStickyScroll" = true;
    "workbench.tree.indent" = 12;
    "workbench.tree.renderIndentGuides" = "always";
    "html.hover.references" = false;
    "css.hover.references" = false;
    "explorer.fileNesting.patterns" = {
      "*.ts" = "\${capture}.js";
      "*.js" = "\${capture}.js.map, \${capture}.min.js, \${capture}.d.ts";
      "*.jsx" = "\${capture}.js";
      "*.tsx" = "\${capture}.ts";
      "tsconfig.json" = "tsconfig.*.json";
      "package.json" = "package-lock.json, yarn.lock, pnpm-lock.yaml, bun.lockb";
      "*.sqlite" = "\${capture}.\${extname}-*";
      "*.db" = "\${capture}.\${extname}-*";
      "*.sqlite3" = "\${capture}.\${extname}-*";
      "*.db3" = "\${capture}.\${extname}-*";
      "*.sdb" = "\${capture}.\${extname}-*";
      "*.s3db" = "\${capture}.\${extname}-*";
    };
    "[svg]" = {
      "editor.defaultFormatter" = "jock.svg";
    };
    "[json]" = {
      "editor.defaultFormatter" = "vscode.json-language-features";
    };
    "terminal.integrated.enableMultiLinePasteWarning" = "never";
    "workbench.externalBrowser" = "zen-beta";
    "[xml]" = {
      "editor.defaultFormatter" = "redhat.vscode-xml";
    };
    "playwright.reuseBrowser" = false;
    "playwright.showTrace" = false;
    "xml.server.vmargs" = "-Xmx128M";
    "sherlock.userId" = "5a57ae87-af19-4a54-894f-795eb336ea14";
    "sherlock.previewLanguageTag" = "en";
    "git.openRepositoryInParentFolders" = "never";
    "files.exclude" = {
      "**/.DS_Store" = false;
    };
    "githubIssues.queries" = [
      {
        label = "My Issues";
        query = "is:open assignee:\${user} repo:\${owner}/\${repository}";
        groupBy = [
          "milestone"
        ];
      }
      {
        label = "Created Issues";
        query = "author:\${user} state:open repo:\${owner}/\${repository} sort:created-desc";
      }
      {
        label = "Recent Issues";
        query = "state:open repo:\${owner}/\${repository} sort:updated-desc";
      }
    ];
    "database-client.autoSync" = true;
    "markdown.extension.tableFormatter.normalizeIndentation" = true;
    "terminal.integrated.stickyScroll.enabled" = false;
    "terminal.integrated.sendKeybindingsToShell" = false;
    "[github-actions-workflow]" = {
      "editor.defaultFormatter" = "redhat.vscode-yaml";
    };
    "workbench.iconTheme" = "vscode-jetbrains-icon-theme-2023-dark";
    "postman.mcp.notifications.postmanMCP" = false;
    "window.newWindowProfile" = "Default";
    "window.dialogStyle" = "custom";
    "workbench.colorTheme" = "NoctaliaTheme";
    "files.watcherExclude" = {
      "**/.bloop" = true;
      "**/.metals" = true;
    };
    "terminal.integrated.enableImages" = true;
    "docker.extension.enableComposeLanguageServer" = false;
    "js/ts.updateImportsOnFileMove.enabled" = "never";
    "json.schemaDownload.trustedDomains" = {
      "https://developer.microsoft.com/json-schemas/" = true;
      "https://inlang.com" = true;
      "https://json-schema.org/" = true;
      "https://json.schemastore.org/" = true;
      "https://next.shadcn-svelte.com" = true;
      "https://raw.githubusercontent.com/devcontainers/spec/" = true;
      "https://raw.githubusercontent.com/microsoft/vscode/" = true;
      "https://schemastore.azurewebsites.net/" = true;
      "https://shadcn-svelte.com" = true;
      "https://turborepo.dev" = true;
      "https://www.schemastore.org/" = true;
    };
    "debug.javascript.autoAttachFilter" = "smart";
    "git.blame.editorDecoration.enabled" = false;
    "testing.coverageToolbarEnabled" = true;
    "chat.disableAIFeatures" = true;
    "dart.flutterSdkPath" = "/home/angus/flutter";
    "python.analysis.typeCheckingMode" = "standard";
    "git.addAICoAuthor" = "off";
    "remote.SSH.useLocalServer" = false;

    "telemetry.telemetryLevel" = "off";
    "telemetry.feedback.enabled" = false;
    "redhat.telemetry.enabled" = false;
  };
in
{
  config = lib.mkIf config.vscode.enable {
    programs = {
      vscode.profiles.default.userSettings = settings;
      vscodium.profiles.default.userSettings = settings;
    };
  };
}
