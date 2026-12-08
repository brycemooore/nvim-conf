# nvim config

Personal [Neovim](https://neovim.io) config, plugin-managed by [lazy.nvim](https://github.com/folke/lazy.nvim). Plugin versions are pinned in `lazy-lock.json`.

## Install

```sh
# back up any existing config first
mv ~/.config/nvim ~/.config/nvim.bak

git clone git@github.com:brycemooore/nvim-conf.git ~/.config/nvim
nvim   # lazy.nvim bootstraps itself and installs everything
```

To sync plugins to the pinned versions after a `git pull`, run `:Lazy restore`.

## Requirements

### Core

| Tool | Why |
| --- | --- |
| [Neovim](https://github.com/neovim/neovim) 0.11+ | Uses `vim.lsp.config` / `vim.lsp.enable`, `vim.uv` |
| [git](https://git-scm.com) | Bootstraps lazy.nvim and plugins |
| [A C compiler](https://gcc.gnu.org) (gcc/clang) | Builds treesitter parsers |
| [tree-sitter CLI](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md) | Required by nvim-treesitter's `main` branch to build parsers |
| [Node.js](https://nodejs.org) + npm | Mason installs `jsonls` and `ts_ls` with npm |
| A [Nerd Font](https://www.nerdfonts.com) | Icons in lualine, bufferline, etc. |

### Used by keymaps

| Tool | Keymap | Install |
| --- | --- | --- |
| [yazi](https://github.com/sxyazi/yazi) | `<leader>e` / `<leader>E` file explorer (netrw is disabled) | `brew install yazi` |
| [lazydocker](https://github.com/jesseduffield/lazydocker) | `<leader>pd` | `brew install lazydocker` |
| [posting](https://github.com/darrenburns/posting) | `<leader>pp` HTTP client | `brew install posting` |
| [lumen](https://github.com/jnsahaj/lumen) | `<leader>gl`, `<leader>gL` / `:Lumen [args]` diff viewer | `brew install lumen` |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | `<leader>fg` live grep (Telescope) | `brew install ripgrep` |
| [fd](https://github.com/sharkdp/fd) | Faster `<leader>ff` file finding (optional) | `brew install fd` |

### Language tooling

| Tool | Why | Install |
| --- | --- | --- |
| [rustup](https://rustup.rs) (provides `rust-analyzer`) | Rust LSP, not installed by Mason | `rustup component add rust-analyzer` |
| [cargo-nextest](https://github.com/nextest-rs/nextest) | Rust tests via neotest-rust | `cargo install cargo-nextest --locked` |
| A JDK | Runtime for `jdtls` | `sdk install java` or `brew install openjdk` |
| [jdtls](https://github.com/eclipse-jdtls/eclipse.jdt.ls) | Java LSP, from Homebrew instead of Mason ([why](docs/jdtls.md)) | `brew install jdtls` |

LSP servers installed automatically by [Mason](https://github.com/mason-org/mason.nvim): `lua_ls`, `ts_ls`, `pyright`, `html`, `cssls`, `jsonls`, `harper_ls`.

## Plugins

**Core / LSP / completion**
- [folke/lazy.nvim](https://github.com/folke/lazy.nvim): plugin manager
- [nvim-lua/plenary.nvim](https://github.com/nvim-lua/plenary.nvim): Lua utilities used by several plugins
- [mason-org/mason.nvim](https://github.com/mason-org/mason.nvim) and [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim): LSP server installer
- [neovim/nvim-lspconfig](https://github.com/neovim/nvim-lspconfig): LSP configs
- [hrsh7th/nvim-cmp](https://github.com/hrsh7th/nvim-cmp) with [cmp-nvim-lsp](https://github.com/hrsh7th/cmp-nvim-lsp), [cmp-buffer](https://github.com/hrsh7th/cmp-buffer), [cmp-path](https://github.com/hrsh7th/cmp-path)
- [L3MON4D3/LuaSnip](https://github.com/L3MON4D3/LuaSnip) and [saadparwaiz1/cmp_luasnip](https://github.com/saadparwaiz1/cmp_luasnip): snippets
- [nvim-treesitter/nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter): syntax and indent

**Navigation / git / testing**
- [nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim): fuzzy finder
- [sindrets/diffview.nvim](https://github.com/sindrets/diffview.nvim): diff and merge views
- [lewis6991/gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim): git signs in the gutter
- [nvim-neotest/neotest](https://github.com/nvim-neotest/neotest), [nvim-nio](https://github.com/nvim-neotest/nvim-nio), [rouge8/neotest-rust](https://github.com/rouge8/neotest-rust): test runner
- [hedyhli/outline.nvim](https://github.com/hedyhli/outline.nvim): symbol outline
- [mikavilpas/yazi.nvim](https://github.com/mikavilpas/yazi.nvim): yazi file explorer, replaces netrw
- [akinsho/toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim): floating terminals for posting, lazydocker, lumen

**Editing / UI**
- [numToStr/Comment.nvim](https://github.com/numToStr/Comment.nvim)
- [windwp/nvim-autopairs](https://github.com/windwp/nvim-autopairs)
- [folke/which-key.nvim](https://github.com/folke/which-key.nvim)
- [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim): colorscheme
- [nvim-lualine/lualine.nvim](https://github.com/nvim-lualine/lualine.nvim): statusline
- [akinsho/bufferline.nvim](https://github.com/akinsho/bufferline.nvim): buffer tabs
- [nvim-tree/nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons): file icons
- [lukas-reineke/indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)
- [RRethy/vim-illuminate](https://github.com/RRethy/vim-illuminate)

**Writing**
- [DaanHessen/nvim-docx](https://github.com/DaanHessen/nvim-docx): edit and export `.docx`
- [folke/zen-mode.nvim](https://github.com/folke/zen-mode.nvim) and [folke/twilight.nvim](https://github.com/folke/twilight.nvim)
- [MeanderingProgrammer/render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)
- [reedes/vim-pencil](https://github.com/reedes/vim-pencil)
- [joshuadanpeterson/typewriter.nvim](https://github.com/joshuadanpeterson/typewriter.nvim)

## Layout

```
init.lua                 entry point
lua/bryce/init.lua       sets leader, loads lazy_init, remap, set
lua/bryce/lazy_init.lua  bootstraps lazy.nvim
lua/bryce/lazy/*.lua     one plugin spec file per plugin
after/ftplugin/          per-filetype settings (markdown)
```
