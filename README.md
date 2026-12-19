# omniwidget Homebrew Tap

Install the standalone macOS `arm64` tools for [omniwidget](https://omniwidget.github.io/omniwidget/):

```sh
brew install omniwidget/tap/omniwidget
omniwidget setup
```

Included binaries:

- `omniwidget` — unified CLI (`setup`, `uninstall`, `mcp`, `daemon`, `register-claude`, `render`)
- `omniwidget-mcp` — stdio MCP server with prebuilt MCP Apps live preview
- `widgetd` — background daemon building widget instances and running data sources
- `owrender` — headless SwiftUI renderer (exports PNGs from IR JSON)
- `omniwidget-companion` — floating native desktop widget panels

To build the per-team signed macOS & iOS WidgetKit extensions (`Omniwidget.app`), see [omniwidget/omniwidget](https://github.com/omniwidget/omniwidget).
