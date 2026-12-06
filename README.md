# vsc-nvim

A minimal Neovim config that stays close to native Vim. It keeps Vim's motions such as `w` `e` `b` and Neovim's built-in keys such as `gc`, `[b` `]b` and `]d` `[d`, and adds [LazyVim](https://www.lazyvim.org/keymaps)-style `<leader>` keys on top. The same keys work in two places:

- **Terminal Neovim**: a lean IDE for TypeScript, Go and Lua with LSP, completion, Telescope, Treesitter, git, Vitest and Prettier.
- **VS Code**, through the [VS Code Neovim](https://marketplace.visualstudio.com/items?itemName=asvetliakov.vscode-neovim) extension. Only the editing plugins load there, and `<leader>` keys run VS Code commands.

## Requirements

- Neovim 0.12+
- git, a C compiler and make (macOS: `xcode-select --install`)
- [tree-sitter CLI](https://github.com/tree-sitter/tree-sitter) 0.26.1+, from your package manager (not npm)
- [ripgrep](https://github.com/BurntSushi/ripgrep)
- Node.js and Go (Mason uses them to install the language servers)
- A [Nerd Font](https://www.nerdfonts.com)

Optional:

- [lazygit](https://github.com/jesseduffield/lazygit) for `<leader>gg`
- [Claude Code](https://claude.com/claude-code) for the `<leader>a` keys
- [mermaid-cli](https://github.com/mermaid-js/mermaid-cli) (`mmdc`) and ImageMagick to render Mermaid diagrams in markdown. This needs a terminal with the Kitty graphics protocol (Ghostty, Kitty, WezTerm).

On macOS:

```sh
brew install neovim tree-sitter-cli ripgrep node go lazygit font-jetbrains-mono-nerd-font
```

## Install

```sh
mv ~/.config/nvim ~/.config/nvim.bak   # back up your current config, if any
git clone https://github.com/kraingkrai-k/vsc-nvim.git ~/.config/nvim
nvim                                   # installs plugins, parsers and language servers
```

Run `:checkhealth` if something is missing.

### VS Code

1. Install [VS Code Neovim](https://marketplace.visualstudio.com/items?itemName=asvetliakov.vscode-neovim).
2. Merge [`vscode-settings-recommended.json`](vscode-settings-recommended.json) into your user `settings.json`.
3. Optional: install [GitLens](https://marketplace.visualstudio.com/items?itemName=eamodio.gitlens) for `<leader>gb` and [Project Manager](https://marketplace.visualstudio.com/items?itemName=alefragnani.project-manager) for `<leader>fp`.

## Keymaps

Leader is `<Space>`. In the terminal, press it and wait: which-key lists every key.

### Terminal and VS Code

| Key | Action |
| --- | --- |
| `<leader><leader>` / `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` / `<leader>fr` | Buffers / recent files |
| `<leader>e` | File explorer |
| `<leader>ss` / `<leader>sS` | Symbols in file / project |
| `[b` / `]b`, `<leader>bd` | Previous / next buffer, close buffer |
| `<leader>\|` / `<leader>-`, `<leader>wd` | Split right / below, close window |
| `<C-h/j/k/l>` | Go to the window left / below / above / right |
| `<leader>cr` / `<leader>ca` / `<leader>cf` | Rename / code action / format |
| `<leader>cd`, `]d` / `[d` | Line diagnostics, next / previous diagnostic |
| `<leader>gg` | Lazygit (VS Code: Source Control) |
| `<leader>gd` / `<leader>gb` | Git diff / blame |
| `]h` / `[h` | Next / previous hunk |
| `<leader>ghs` / `<leader>ghr` / `<leader>ghp` | Stage / reset / preview hunk |
| `s` / `S` | Flash jump / Treesitter selection |
| `gsa` / `gsd` / `gsr` | Add / delete / replace surrounding |
| `<A-w>` / `<A-e>` / `<A-b>` | Word motions that stop inside camelCase (`w` `e` `b` stay native) |
| `jk` | Leave insert mode |

VS Code only: `<leader>fp` projects, `<leader>uz` zen mode.

### Terminal only

| Key | Action |
| --- | --- |
| `<C-s>` | Save |
| `<S-h>` / `<S-l>`, `<leader>bo` | Previous / next buffer, close other buffers |
| `<leader>,` | Switch buffer (most recent first) |
| `<leader>/` or `<leader>sg`, `<leader>sw` | Grep, grep word or selection |
| `<leader>fF` / `<leader>sG` | Find files / grep, including gitignored files |
| `<leader>sb` / `<leader>sR` | Search in buffer / resume last search |
| `<leader>sr` | Search and replace (grug-far) |
| `gd` / `gr` / `gI` / `gy` / `K` | Definition / references / implementation / type definition / hover |
| `<leader>co` / `<leader>cM` / `<leader>cu` | Organize / add missing / remove unused imports (TypeScript) |
| `<leader>xx` / `<leader>xX` | Diagnostics in project / buffer (Trouble) |
| `<leader>tt` / `<leader>tr` / `<leader>tT` | Run test file / nearest / all (Vitest) |
| `<leader>ts` / `<leader>to` / `<leader>tw` | Test summary / output / watch |
| `<leader>wm` | Zoom window |
| `<A-j>` / `<A-k>` | Move line or selection down / up |
| `af` `ac` `aa` `at` `ao` `au` (and `i…`) | Function, class, argument, tag, block, call text objects |
| `]f` `]c` `]a` (and `[…`) | Next / previous function, class, argument |
| `<leader>ab` / `<leader>as` | Send buffer / selection to Claude Code |
| `<leader>aa` / `<leader>ad` | Accept / reject Claude Code's proposed diff |

Native keys that are remapped: `s` / `S` (Flash), `H` / `L` (buffers), `gs` (surround), `<C-l>` (windows), `gr` (references), `]a` / `[a` (arguments).

Differences from LazyVim: `<leader>fg` is live grep (LazyVim: git files), and `<leader>fF` / `<leader>sG` include gitignored files (LazyVim: search from the current directory).

### Claude Code

Claude Code runs in its own terminal next to Neovim, not in a terminal inside it. Start `claude --ide` in the project directory, or run `/ide` in an open session and pick Neovim. Claude then sees the open file and selection.

## Language servers and formatting

Mason installs `vtsls` (TypeScript/JavaScript), `eslint`, `gopls` and `lua_ls`. ESLint attaches only in projects that have an ESLint config.

Prettier formats on save only in projects with a Prettier config (`.prettierrc*` or a `prettier` key in `package.json`), using the project's own Prettier.

## Structure

```text
init.lua                          bootstrap lazy.nvim, load plugins per environment
lua/config/options.lua            options
lua/config/keymaps.lua            keymaps: VS Code, terminal, shared
lua/plugins/common.lua            plugins for both environments
lua/plugins/standalone.lua        plugins for terminal Neovim
vscode-settings-recommended.json  VS Code settings to merge
```

## License

[MIT](LICENSE)
