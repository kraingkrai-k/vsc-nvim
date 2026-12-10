# vsc-nvim

A minimal Neovim config that stays close to native Vim: Vim's own keys work as usual, with a small set of plugins and [LazyVim](https://www.lazyvim.org/keymaps)-style `<leader>` keys on top. It runs in two places:

- **Terminal Neovim**: a lean IDE for TypeScript, Go and Lua.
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

## Plugins

Loaded in both places:

- [flash.nvim](https://github.com/folke/flash.nvim): jump with `s`, select a Treesitter node with `S`
- [mini.surround](https://github.com/nvim-mini/mini.surround): add, delete and replace surroundings with `gsa`, `gsd`, `gsr`
- [mini.pairs](https://github.com/nvim-mini/mini.pairs): close brackets and quotes
- [nvim-spider](https://github.com/chrisgrieser/nvim-spider): camelCase-aware `<A-w>`, `<A-e>`, `<A-b>`, while `w` `e` `b` stay native. VS Code doesn't pass Alt keys to Neovim unless you add a `vscode-neovim.send` keybinding.

Terminal only:

- **UI**: [tokyonight](https://github.com/folke/tokyonight.nvim), [lualine](https://github.com/nvim-lualine/lualine.nvim), [bufferline](https://github.com/akinsho/bufferline.nvim), [nvim-tree](https://github.com/nvim-tree/nvim-tree.lua), [which-key](https://github.com/folke/which-key.nvim), [render-markdown](https://github.com/MeanderingProgrammer/render-markdown.nvim), [snacks.nvim](https://github.com/folke/snacks.nvim) (lazygit, zoom, images)
- **Search**: [telescope](https://github.com/nvim-telescope/telescope.nvim) with [fzf-native](https://github.com/nvim-telescope/telescope-fzf-native.nvim), [grug-far](https://github.com/MagicDuck/grug-far.nvim) (search and replace)
- **Code**: [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) and [Mason](https://github.com/mason-org/mason.nvim) (vtsls, eslint, gopls, lua_ls, jsonls), [blink.cmp](https://github.com/saghen/blink.cmp), [conform](https://github.com/stevearc/conform.nvim) (Prettier), [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) with [textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects), [mini.ai](https://github.com/nvim-mini/mini.ai), [ts-comments](https://github.com/folke/ts-comments.nvim), [nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag), [trouble](https://github.com/folke/trouble.nvim)
- **Git and tests**: [gitsigns](https://github.com/lewis6991/gitsigns.nvim), [neotest](https://github.com/nvim-neotest/neotest) with [neotest-vitest](https://github.com/marilari88/neotest-vitest)
- **AI**: [claudecode.nvim](https://github.com/coder/claudecode.nvim) connects Claude Code running in another terminal: start `claude --ide`, or run `/ide` and pick Neovim

Prettier formats on save only in projects with a Prettier config (`.prettierrc*` or a `prettier` key in `package.json`) and Prettier in `node_modules`. Elsewhere `<leader>cf` formats with the language server, so JSON and JSONC format in any project through jsonls. ESLint attaches only in projects with an ESLint config.

## Keys

Native Vim keys work as usual, except `s` `S` (Flash), `H` `L` (previous / next buffer), `n` `N` (always search forward / backward), `gs` (surround), `gr` (references), `]` / `[` with `a` `A` `f` `C` (Treesitter argument, function and class motions in code files) and `jk` in insert mode (Escape).

`<leader>` is `<Space>`. Leader keys follow LazyVim, except `<leader>fg` (live grep) and `<leader>fF` / `<leader>sG` (include gitignored files). In the terminal, press `<Space>` and which-key lists every key. In VS Code the same keys run VS Code commands, defined in [`lua/config/keymaps.lua`](lua/config/keymaps.lua).

## License

[MIT](LICENSE)
