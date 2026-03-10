-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Load packer first so plugin spec is available (needed for fresh install)
require("pretzelstec.packer")

require("pretzelstec.set")
require("pretzelstec.remap")

-- set termguicolors to enable highlight groups
vim.opt.termguicolors = true

-- Plugin setup (pcall so config works before :PackerSync on fresh install)
local ok_telescope, telescope = pcall(require, "telescope")
if ok_telescope and telescope then
  telescope.setup{
    defaults = { file_ignore_patterns = { "node_modules", ".git", "dist", "build", ".angular", ".vscode" } }
  }
end

local ok_tree, nvim_tree = pcall(require, "nvim-tree")
if ok_tree and nvim_tree then
  nvim_tree.setup({
    sort = { sorter = "case_sensitive" },
    view = { width = 70 },
    renderer = { group_empty = true },
    filters = { dotfiles = true },
  })
end
