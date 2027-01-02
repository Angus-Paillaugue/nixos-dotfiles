{ config, lib, ... }:
let
  font = "JetBrainsMono Nerd Font";
  settings = {
    "[css]".editor.defaultFormatter = "vscode.css-language-features";
    "[dockercompose]".editor = {
      autoIndent = "advanced";
      defaultFormatter = "redhat.vscode-yaml";
      insertSpaces = true;
      quickSuggestions = {
        comments = false;
        other = true;
        strings = true;
      };
      tabSize = 2;
    };
    "[github-actions-workflow]".editor.defaultFormatter = "redhat.vscode-yaml";
    "[java]".editor.defaultFormatter = "redhat.java";
    "[json]".editor.defaultFormatter = "vscode.json-language-features";
    "[markdown]".editor.defaultFormatter = "yzhang.markdown-all-in-one";
    "[nix]".editor.defaultFormatter = "jnoortheen.nix-ide";
    "[python]".editor = {
      codeActionsOnSave.source.organizeImports.ruff = "explicit";
      defaultFormatter = "ms-python.black-formatter";
      formatOnType = true;
    };
    "[shellscript]".editor.defaultFormatter = "mads-hartmann.bash-ide-vscode";
    "[svelte]".editor.defaultFormatter = "esbenp.prettier-vscode";
    "[svg]".editor.defaultFormatter = "jock.svg";
    "[toml]".editor.defaultFormatter = "tamasfe.even-better-toml";
    "[xml]".editor.defaultFormatter = "redhat.vscode-xml";
    "[yaml]".editor.defaultFormatter = "redhat.vscode-yaml";
    cSpell.language = "en,fr,en-GB,en-US,fr-FR";
    chat.disableAIFeatures = true;
    console-ninja.featureSet = "Community";
    css = {
      hover.references = false;
      lint.unknownAtRules = "ignore";
    };
    database-client.autoSync = true;
    debug = {
      console.fontFamily = font;
      javascript.autoAttachFilter = "smart";
    };
    docker.extension.enableComposeLanguageServer = false;
    editor = {
      accessibilitySupport = "off";
      codeLensFontFamily = font;
      cursorBlinking = "smooth";
      cursorSmoothCaretAnimation = "on";
      cursorWidth = 2;
      defaultFormatter = "esbenp.prettier-vscode";
      fontFamily = font;
      fontLigatures = true;
      fontSize = 16;
      fontWeight = "400";
      formatOnPaste = false;
      formatOnSave = true;
      formatOnSaveMode = "modifications";
      glyphMargin = false;
      guides = {
        bracketPair = "active";
        indentation = true;
      };
      inlayHints.fontFamily = font;
      minimap = {
        maxColumn = 1;
        renderCharacters = false;
      };
      mouseWheelZoom = false;
      occurrencesHighlight = "off";
      smoothScrolling = true;
      stickyScroll.enabled = true;
      tabSize = 2;
      wordWrap = "on";
    };
    errorLens = {
      enabledDiagnosticLevels = [
        "error"
        "warning"
      ];
      fontFamily = font;
    };
    explorer = {
      compactFolders = false;
      confirmDelete = false;
      confirmDragAndDrop = false;
      confirmPasteNative = false;
      fileNesting.patterns = {
        "*.db" = "\${capture}.\${extname}-*";
        "*.db3" = "\${capture}.\${extname}-*";
        "*.js" = "\${capture}.js.map, \${capture}.min.js, \${capture}.d.ts";
        "*.jsx" = "\${capture}.js";
        "*.s3db" = "\${capture}.\${extname}-*";
        "*.sdb" = "\${capture}.\${extname}-*";
        "*.sqlite" = "\${capture}.\${extname}-*";
        "*.sqlite3" = "\${capture}.\${extname}-*";
        "*.ts" = "\${capture}.js";
        "*.tsx" = "\${capture}.ts";
        "package.json" = "package-lock.json, yarn.lock, pnpm-lock.yaml, bun.lockb";
        "tsconfig.json" = "tsconfig.*.json";
      };
    };
    files = {
      autoSave = "afterDelay";
      exclude = {
        "**/.DS_Store" = false;
      };
      insertFinalNewline = true;
      trimFinalNewlines = true;
      trimTrailingWhitespace = true;
      watcherExclude = {
        "**/.bloop" = true;
        "**/.metals" = true;
      };
    };
    git = {
      addAICoAuthor = "off";
      autofetch = true;
      blame.editorDecoration.enabled = false;
      confirmSync = false;
      enableSmartCommit = true;
      ignoreRebaseWarning = true;
      mergeEditor = true;
      openRepositoryInParentFolders = "never";
    };
    githubIssues.queries = [
      {
        groupBy = [
          "milestone"
        ];
        label = "My Issues";
        query = "is:open assignee:\${user} repo:\${owner}/\${repository}";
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
    highlight-matching-tag.styles = {
      closing.name.highlight = "#45858864";
      opening.name.highlight = "#45858864";
    };
    html.hover.references = false;
    i18n-ally = {
      displayLanguage = "en";
      enabledFrameworks = [
        "svelte"
      ];
    };
    "js/ts".updateImportsOnFileMove.enabled = "never";
    json.schemaDownload.trustedDomains = {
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
    markdown = {
      extension = {
        print.theme = "dark";
        tableFormatter.normalizeIndentation = true;
        toc.orderedList = true;
      };
      validate.enabled = true;
    };
    markdown-preview-enhanced.codeBlockTheme = "github.css";
    notebook = {
      cellToolbarLocation = {
        default = "right";
        jupyter-notebook = "left";
      };
      compactView = false;
      output.fontFamily = font;
    };
    playwright = {
      reuseBrowser = false;
      showTrace = false;
    };
    postman.mcp.notifications.postmanMCP = false;
    prettier = {
      requireConfig = true;
      singleQuote = true;
    };
    python.analysis.typeCheckingMode = "standard";
    redhat.telemetry.enabled = false;
    remote = {
      autoForwardPorts = false;
      SSH ={
        useLocalServer = false;
        remotePlatform.server = "linux";
      };
    };
    scm.inputFontFamily = font;
    security.workspace.trust.untrustedFiles = "open";
    svelte = {
      enable-ts-plugin = true;
      plugin.svelte.format.config.singleQuote = true;
    };
    svg.preview.mode = "svg";
    telemetry = {
      feedback.enabled = false;
      telemetryLevel = "off";
    };
    template-string-converter.validLanguages = [
      "svelte"
      "typescript"
      "javascript"
      "typescriptreact"
      "javascriptreact"
      "html"
      "handlebars"
    ];
    terminal.integrated = {
      cursorStyle = "line";
      cursorWidth = 2;
      defaultProfile.linux = "fish";
      enableImages = true;
      enableMultiLinePasteWarning = "never";
      env.linux = {
        GIO_MODULE_DIR = null;
        GTK_PATH = null;
      };
      fontFamily = font;
      fontSize = 16;
      ignoreBracketedPasteMode = true;
      profiles = {
        linux = {
          bash = {
            icon = "terminal-bash";
            path = "bash";
          };
          fish.path = "fish";
          zsh.path = "zsh";
        };
      };
      scrollback = 10000;
      sendKeybindingsToShell = false;
      smoothScrolling = true;
      stickyScroll.enabled = false;
    };
    testing.coverageToolbarEnabled = true;
    update.mode = "none";
    window = {
      customMenuBarAltFocus = false;
      dialogStyle = "custom";
      enableMenuBarMnemonics = false;
      newWindowProfile = "Default";
      restoreWindows = "preserve";
    };
    workbench = {
      activityBar.location = "top";
      colorTheme = "NoctaliaTheme";
      editor = {
        closeEmptyGroups = false;
        labelFormat = "short";
        untitled.labelFormat = "name";
        wrapTabs = true;
      };
      externalBrowser = "zen-beta";
      iconTheme = "vscode-jetbrains-icon-theme-2023-dark";
      list.smoothScrolling = true;
      panel.defaultLocation = "right";
      startupEditor = "none";
      tree = {
        enableStickyScroll = true;
        indent = 12;
        renderIndentGuides = "always";
      };
    };
    xml.server.vmargs = "-Xmx128M";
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
