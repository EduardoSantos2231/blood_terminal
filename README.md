# BloodTerm

Terminal emulator nativo escrito em [Blood](https://github.com/anomalyco/blood), com PTY real, abas, painéis divididos e visual próprio sem barra de título do sistema.

![BloodTerm](assets/screenshots/terminal.png)

## Recursos

- Terminal real com PTY: shell interativo, cores 24-bit, alternate screen, mouse, redimensionamento e colagem.
- Abas e painéis divididos (arraste abas para reordenar e divisórias para redimensionar).
- Janela borderless com barra própria e botão de fechar tudo.
- Zoom por teclado e roda do mouse.
- Configurações com persistência em `~/.config/bloodterm/settings`:
  - tamanho da fonte;
  - temas: Dark, Light, Nord, Tokyo Night, Gruvbox e Catppuccin;
  - cursor piscando e copiar ao selecionar;
  - atalhos configuráveis para teclas e roda do mouse.
- Atalhos padrão:
  - `Ctrl + roda cima/baixo` — zoom (roda sem `Ctrl` rola o terminal)
  - `Ctrl + =` / `Ctrl + -` / `Ctrl + 0` — zoom / reset
  - `Ctrl+Shift+T` — nova aba
  - `Ctrl+Shift+W` — fechar painel/aba
  - `Ctrl+Shift+D` — dividir colunas
  - `Ctrl+Shift+E` — dividir linhas
  - `F11` — tela cheia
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

O script compila `terminal_blood.main` e instala o binário em `~/.local/bin/bloodterm`.

Para rodar direto pelo toolchain:

```sh
blood check
blood test
BLOOD_CC="$HOME/.local/bin/wgpu-clang" blood build terminal_blood.main -o bloodterm
```

## Estrutura

- `app/` — código do aplicativo (`main.blood`, `main_tests.blood`, `package.blood`).
- `vendor/` — bibliotecas vendorizadas `ui`, `ui.terminal`, `ui.tokens`, `vt` e `pty`.
- `build.sh` — compilação e instalação local.
- `assets/screenshots/` — capturas usadas neste README.

## Versão

`v0.0.1`
