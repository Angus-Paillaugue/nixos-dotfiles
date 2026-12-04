{ config, lib, ... }:
let
  font = "JetBrainsMono Nerd Font";
in
{
  config = lib.mkIf config.vscodium.enable {
    programs.vscode.profiles.default.userSettings = {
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
        "editor.formatOnSave" = true;
        "editor.codeActionsOnSave" = {
          "source.organizeImports.ruff" = "explicit";
        };
      };
      "[scss]" = {
        "editor.defaultFormatter" = "sibiraj-s.vscode-scss-formatter";
      };
      "[svelte]" = {
        "editor.defaultFormatter" = "esbenp.prettier-vscode";
      };
      "chat.editor.fontFamily" = font;
      "console-ninja.featureSet" = "Community";
      "cSpell.language" = "en,fr,en-GB,en-US,fr-FR";
      "cSpell.userWords" = [
        "dayjs"
      ];
      "css.lint.unknownAtRules" = "ignore";
      "debug.console.fontFamily" = font;
      "editor.accessibilitySupport" = "off";
      "editor.codeActionsOnSave" = {
      };
      "editor.codeLensFontFamily" = font;
      "editor.cursorBlinking" = "smooth";
      "editor.cursorSmoothCaretAnimation" = "on";
      "editor.cursorWidth" = 2;
      "editor.defaultFormatter" = "esbenp.prettier-vscode";
      "editor.fontFamily" = font;
      "editor.fontLigatures" = true;
      "editor.fontWeight" = "400";
      "editor.formatOnPaste" = true;
      "github.copilot.editor.enableCodeActions" = false;
      "editor.formatOnSave" = true;
      "editor.formatOnSaveMode" = "modifications";
      "editor.glyphMargin" = false;
      "editor.guides.bracketPairs" = "active";
      "editor.guides.indentation" = true;
      "editor.inlayHints.fontFamily" = font;
      "editor.minimap.maxColumn" = 1;
      "editor.minimap.renderCharacters" = false;
      "editor.mouseWheelZoom" = false;
      "editor.occurrencesHighlight" = "off";
      "editor.smoothScrolling" = true;
      "editor.stickyScroll.enabled" = true;
      "editor.tabSize" = 2;
      "editor.wordWrap" = "on";
      "errorLens.enabledDiagnosticLevels" = [
        "error"
        "warning"
      ];
      "errorLens.fontFamily" = font;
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
      "gitlens.graph.layout" = "editor";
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
      "notebook.formatOnSave.enabled" = true;
      "notebook.output.fontFamily" = font;
      "prettier.requireConfig" = true;
      "prettier.singleQuote" = true;
      "redhat.telemetry.enabled" = false;
      "scm.inputFontFamily" = font;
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
      "terminal.integrated.fontFamily" = font;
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
      # "workbench.colorCustomizations" = {
      #   "[Atom One Dark]" = {
      #     "activityBarBadge.background" = "#ff3c00";
      #     "badge.background" = "#ff3c00b9";
      #     "button.background" = "#ff3c00b9";
      #     "button.hoverBackground" = "#ff3c00";
      #     "dropdown.border" = "#ff3c00";
      #     "editor.selectionBackground" = "#4d4d4d";
      #     "editorCursor.foreground" = "#ff3c00b9";
      #     "extensionButton.background" = "#ff3c00";
      #     "extensionButton.hoverBackground" = "#ff3c00b9";
      #     focusBorder = "#ff3c00b9";
      #     "progressBar.background" = "#ff3c00";
      #     "statusBarItem.remoteBackground" = "#ff3c00b9";
      #     "statusBarItem.remoteHoverBackground" = "#ff3c00";
      #   };
      #   "[Nord Aurora Darker]" = {
      #     "activityBarBadge.background" = "#88C0D0";
      #     "badge.background" = "#88C0D0b9";
      #     "button.background" = "#88C0D0b9";
      #     "button.hoverBackground" = "#88C0D0";
      #     "dropdown.border" = "#88C0D0";
      #     "editorBracketHighlight.foreground1" = "#5E81AC";
      #     "editorBracketHighlight.foreground2" = "#EBCB8B";
      #     "editorBracketHighlight.foreground3" = "#D08770";
      #     "editorBracketHighlight.foreground4" = "#B48EAD";
      #     "editorBracketHighlight.foreground5" = "#A3BE8C";
      #     "editorBracketHighlight.foreground6" = "#BF616A";
      #     "editorBracketPairGuide.activeBackground1" = "#5E81AC9E";
      #     "editorBracketPairGuide.activeBackground2" = "#EBCB8B64";
      #     "editorBracketPairGuide.activeBackground3" = "#D0877064";
      #     "editorBracketPairGuide.activeBackground4" = "#B48EAD64";
      #     "editorBracketPairGuide.activeBackground5" = "#A3BE8C64";
      #     "editorBracketPairGuide.activeBackground6" = "#BF616A64";
      #     "editorCursor.foreground" = "#88C0D0b9";
      #     "extensionButton.background" = "#88C0D0";
      #     "extensionButton.hoverBackground" = "#88C0D0b9";
      #     focusBorder = "#88C0D0b9";
      #     "progressBar.background" = "#88C0D0";
      #     "statusBarItem.remoteBackground" = "#88C0D0b9";
      #     "statusBarItem.remoteHoverBackground" = "#88C0D0";
      #     "terminal.ansiBlack" = "#3B4252";
      #     "terminal.ansiBlue" = "#81A1C1";
      #     "terminal.ansiBrightBlack" = "#4C566A";
      #     "terminal.ansiBrightBlue" = "#81A1C1";
      #     "terminal.ansiBrightCyan" = "#8FBCBB";
      #     "terminal.ansiBrightGreen" = "#A3BE8C";
      #     "terminal.ansiBrightMagenta" = "#B48EAD";
      #     "terminal.ansiBrightRed" = "#BF616A";
      #     "terminal.ansiBrightWhite" = "#ECEFF4";
      #     "terminal.ansiBrightYellow" = "#EBCB8B";
      #     "terminal.ansiCyan" = "#88C0D0";
      #     "terminal.ansiGreen" = "#A3BE8C";
      #     "terminal.ansiMagenta" = "#B48EAD";
      #     "terminal.ansiRed" = "#BF616A";
      #     "terminal.ansiWhite" = "#E5E9F0";
      #     "terminal.ansiYellow" = "#EBCB8B";
      #     "terminal.background" = "#2E3440";
      #     "terminal.foreground" = "#D8DEE9";
      #     "tree.indentGuidesStroke" = "#4C566A";
      #   };
      #   "[Gruvbox Minor Dark Medium]" = {
      #     "editorBracketHighlight.foreground1" = "#fb4934";
      #     "editorBracketHighlight.foreground2" = "#b8bb26";
      #     "editorBracketHighlight.foreground3" = "#fabd2f";
      #     "editorBracketHighlight.foreground4" = "#83a598";
      #     "editorBracketHighlight.foreground5" = "#d3869b";
      #     "editorBracketHighlight.foreground6" = "#8ec07c";
      #     "editorBracketPairGuide.activeBackground1" = "#fb493464";
      #     "editorBracketPairGuide.activeBackground2" = "#b8bb2664";
      #     "editorBracketPairGuide.activeBackground3" = "#fabd2f64";
      #     "editorBracketPairGuide.activeBackground4" = "#83a59864";
      #     "editorBracketPairGuide.activeBackground5" = "#d3869b64";
      #     "editorBracketPairGuide.activeBackground6" = "#8ec07c64";
      #     "tree.indentGuidesStroke" = "#665c54";
      #   };
      # };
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
      "i18n-ally.ignoredLocales" = [

      ];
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
      "gitlens.currentLine.enabled" = false;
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
      # "[sql]" = {
      #   "editor.defaultFormatter" = "cweijan.vscode-mysql-client2";
      #   "editor.formatOnPaste" = true;
      #   "editor.formatOnSave" = true;
      # };
      "markdown.extension.tableFormatter.normalizeIndentation" = true;
      "terminal.integrated.stickyScroll.enabled" = false;
      "editor.fontSize" = 16;
      "terminal.integrated.sendKeybindingsToShell" = true;
      "github.copilot.nextEditSuggestions.enabled" = false;
      "[shellscript]" = {
        "editor.defaultFormatter" = "mads-hartmann.bash-ide-vscode";
      };
      # "chat.instructionsFilesLocations" = {
      #   ".github/instructions" = true;
      #   ".claude/rules" = true;
      #   "~/.copilot/instructions" = true;
      #   "~/.claude/rules" = true;
      #   "/tmp/postman-collections-post-response.instructions.md" = true;
      #   "/tmp/postman-collections-pre-request.instructions.md" = true;
      #   "/tmp/postman-folder-post-response.instructions.md" = true;
      #   "/tmp/postman-folder-pre-request.instructions.md" = true;
      #   "/tmp/postman-http-request-post-response.instructions.md" = true;
      #   "/tmp/postman-http-request-pre-request.instructions.md" = true;
      # };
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
      "[github-actions-workflow]" = {
        "editor.defaultFormatter" = "redhat.vscode-yaml";
      };
      "workbench.iconTheme" = "vscode-jetbrains-icon-theme-2023-dark";
      "gitlens.ai.model" = "vscode";
      "gitlens.ai.vscode.model" = "copilot:gpt-4.1";
      "postman.mcp.notifications.postmanMCP" = false;
      "window.newWindowProfile" = "Default";
      "window.dialogStyle" = "custom";
      "[nix]" = {
        "editor.defaultFormatter" = "jnoortheen.nix-ide";
      };
      "workbench.colorTheme" = "NoctaliaTheme";
      "chat.mcp.gallery.enabled" = true;
      "files.watcherExclude" = {
        "**/.bloop" = true;
        "**/.metals" = true;
      };
      "terminal.integrated.enableImages" = true;
      "docker.extension.enableComposeLanguageServer" = false;
      "js/ts.updateImportsOnFileMove.enabled" = "never";
      "chat.viewSessions.orientation" = "stacked";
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
      "gitlens.codeLens.authors.enabled" = false;
      "gitlens.codeLens.recentChange.enabled" = false;
      "testing.coverageToolbarEnabled" = true;
      "chat.tools.urls.autoApprove" = {
        "https://code.visualstudio.com" = true;
        "https://github.com/microsoft/vscode/wiki/*" = true;
        "https://bun.sh" = {
          approveRequest = false;
          approveResponse = true;
        };
      };
      "dart.flutterSdkPath" = "/home/angus/flutter";
      "python.analysis.typeCheckingMode" = "standard";
      "github.copilot.enable" = {
        "*" = true;
        plaintext = false;
        markdown = false;
        scminput = false;
        dotenv = false;
      };
      "git.addAICoAuthor" = "off";
    };
  };
}
