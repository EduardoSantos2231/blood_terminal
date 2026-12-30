# BloodTerm plugins

Plugins live in `~/.config/bloodterm/plugins/<plugin-id>/` and are enabled by a `plugin.conf` file:

```ini
id=themes
name=Themes
enabled=1
```

Every enabled plugin can provide:

- `*.theme` files in its directory: palette-only themes loaded into Configurações → Tema.
- `bin/` directory: prepended to `PATH` inside terminals spawned by BloodTerm.

## Theme plugin (`themes`)

Drop a `.theme` file in `~/.config/bloodterm/plugins/themes/`. Keys are `name`, `dark` (`1`/`0`), and `#rrggbb` colors:

`bg`, `fg`, `accent`, `bar`, `tab_active`, `tab_hover`, `muted`, `divider`, `black`, `red`, `green`, `yellow`, `blue`, `magenta`, `cyan`, `white`, `bright_black`, `bright_red`, `bright_green`, `bright_yellow`, `bright_blue`, `bright_magenta`, `bright_cyan`, `bright_white`.

The plugin is hot-loaded on the next start (no rebuild needed).

## Markdown plugin (`markdown`)

Provides a `cat` shim in `plugins/markdown/bin/`. When every file argument ends in `.md`/`.markdown`, it calls `bloodterm --render-markdown <file>` instead of raw `cat`, rendering headings, lists, code, inline formatting and clickable links with ANSI colors.

Disable it with `enabled=0` in `plugins/markdown/plugin.conf`.
