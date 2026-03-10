# pretzelstec Neovim config

## Fresh install setup

On a new machine (or after cloning this config), do the following.

### 1. Bootstrap Packer

Packer must be cloned into the config’s pack path before it can install other plugins. From a shell (with this config at `~/.config/nvim`):

```bash

```

If your config lives elsewhere, use that directory instead (e.g. `$HOME/.config/nvim/pack/packer/start/packer.nvim`).

### 2. Install plugins

Start Neovim:

```bash
nvim
```

Then run:

```
:PackerSync
```

Wait for plugins to install. Optionally compile the loader and quit:

```
:PackerCompile
:qa
```

### 3. Use Neovim

Open `nvim` again; plugins and config should load normally.

---

**Plugins used:** Packer, Tokyo night, Telescope, nvim-tree, LSP (nvim-lspconfig, Mason), nvim-cmp and sources, etc. See `lua/pretzelstec/packer.lua` for the full list.
