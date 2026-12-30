# BloodTerm

Terminal emulator nativo escrito em [Blood](https://github.com/anomalyco/blood), com PTY real, abas, painéis divididos e visual próprio sem barra de título do sistema.

![BloodTerm](assets/screenshots/terminal.png)

## Recursos

- Terminal real com PTY: shell interativo, cores 24-bit, alternate screen, mouse, redimensionamento e colagem.
- Abas e painéis divididos (arraste abas para reordenar e divisórias para redimensionar).
- Janela borderless com barra própria e botão de fechar tudo.
- Zoom por teclado e roda do mouse.
- Links clicáveis abertos no aplicativo padrão do sistema, notificações OSC 9/99/777 em toast, campainha visual e confirmação ao fechar abas/painéis com processo em execução.
- Toast "Copiado para o clipboard" ao copiar texto (incluindo copiar ao selecionar).
- Overlays (buscar, colar seguro, confirmação de fechamento, configurações e toasts) acompanham o zoom da fonte.
- Terminal sem padding externo: o conteúdo ocupa toda a área do painel.
- Indicador visual do painel ativo em splits.
- Suporte a linha de comando no padrão `xdg-terminal-exec`: `-e comando`, `--dir=`, `--title=`, `--app-id=`, `--hold`.
- Ecossistema de plugins em `~/.config/bloodterm/plugins/`:
  - **themes**: arquivos `.theme` adicionam novas paletas de cores ao seletor de temas;
  - **markdown**: `cat arquivo.md` renderiza o markdown formatado (títulos, listas, código, negrito, links clicáveis) em vez de texto cru;
  - plugins também podem adicionar comandos via subpasta `bin/`, que é prependida ao `PATH` dos shells abertos pelo BloodTerm.
- Compatível com prompts ricos como **oh-my-posh** (truecolor, Nerd Font, OSC 7/9;9 e OSC 8).
- Configurações abertas como uma aba própria (com botão de fechar na barra de abas) e persistidas em `~/.config/bloodterm/settings`:
  - tamanho da fonte;
  - temas: Dark, Light, Nord, Tokyo Night, Gruvbox e Catppuccin, aplicados imediatamente em toda a UI;
  - scrollback para novos painéis;
  - cursor piscando, copiar ao selecionar e permitir leitura do clipboard via OSC 52;
  - atalhos configuráveis para teclas e roda do mouse.
- Atalhos padrão:
  - `Ctrl + roda cima/baixo` — zoom (roda sem `Ctrl` rola o terminal)
  - `Ctrl + =` / `Ctrl + -` / `Ctrl + 0` — zoom / reset
  - `Ctrl+Shift+T` — nova aba
  - `Ctrl+Shift+W` — fechar painel/aba
  - `Ctrl+Shift+D` — dividir colunas
  - `Ctrl+Shift+E` — dividir linhas
  - `F11` — tela cheia
  - `Ctrl+Shift+C` / `Ctrl+Shift+V` — copiar / colar
  - `Ctrl+Shift+F` — buscar
  - `Ctrl+Shift+K` — limpar scrollback
  - `Ctrl+Tab` / `Ctrl+Shift+Tab` — alternar abas
  - `Ctrl+,` — configurações

## Capturas

### Abas e painéis divididos

![Abas e split panes](assets/screenshots/split.png)

### Configurações e atalhos

![Configurações](assets/screenshots/settings.png)

### Tema Nord

![Tema Nord](assets/screenshots/nord.png)

## Compilar e instalar

O projeto depende do toolchain Blood e de `wgpu-native`. Neste ambiente, o build usa o wrapper `~/.local/bin/wgpu-clang`, que aponta para os headers e bibliotecas do `wgpu-native`:

```sh
./build.sh
```

O script compila `terminal_blood.main`, instala o binário em `~/.local/bin/bloodterm` e atualiza o lançador em `~/.local/share/applications/bloodterm.desktop`.

Para rodar direto pelo toolchain:

```sh
blood check
blood test
BLOOD_CC="$HOME/.local/bin/wgpu-clang" blood build terminal_blood.main -o bloodterm
```

### Definir como terminal padrão (GNOME / xdg-terminal-exec)

O build não altera o terminal padrão do sistema. Para selecionar o BloodTerm como padrão, liste o desktop entry em `~/.config/xdg-terminals.list`:

```text
bloodterm.desktop
```

O arquivo `packaging/bloodterm.desktop` já declara `X-TerminalArgExec=-e`, `X-TerminalArgDir`, `X-TerminalArgTitle`, `X-TerminalArgAppId` e `X-TerminalArgHold`.

## Plugins

O `build.sh` instala os plugins padrão em `~/.config/bloodterm/plugins/` na primeira execução (sem sobrescrever plugins existentes). Detalhes do formato em [`docs/plugins.md`](docs/plugins.md).

- **Tema novo**: crie `~/.config/bloodterm/plugins/themes/meu-tema.theme` com `name`, `dark` e cores `#rrggbb` (`bg`, `fg`, `accent`, `bar`, `tab_active`, `tab_hover`, `muted`, `divider`, `black`, `red`…`bright_white`). O tema aparece no seletor após reiniciar o BloodTerm.
- **Markdown**: o plugin `markdown` fornece um `cat` que detecta arquivos `.md`/`.markdown` e chama `bloodterm --render-markdown`. Para desativar, use `enabled=0` em `plugins/markdown/plugin.conf`. Para usar o `cat` cru, chame `/usr/bin/cat`.

![Suporte a markdown](assets/screenshots/markdown.png)

Exemplo: `cat docs/markdown-demo.md` no BloodTerm.

## Estrutura

- `app/` — código do aplicativo (`main.blood`, `main_tests.blood`, `package.blood`).
- `vendor/` — bibliotecas vendorizadas `ui`, `ui.terminal`, `ui.tokens`, `vt` e `pty`.
- `plugins/` — plugins padrão (`themes` e `markdown`) instalados em `~/.config/bloodterm/plugins/`.
- `docs/plugins.md` — documentação do ecossistema de plugins.
- `packaging/bloodterm.desktop` — desktop entry com suporte a `xdg-terminal-exec`.
- `build.sh` — compilação e instalação local.
- `assets/screenshots/` — capturas usadas neste README.

## Versão

`v0.0.1`
