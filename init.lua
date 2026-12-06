-- Neovim config (LazyVim-standard keymaps): standalone terminal + VS Code (vscode-neovim)

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({ { "Failed to clone lazy.nvim:\n", "ErrorMsg" }, { out, "WarningMsg" } }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("config.options")
require("config.keymaps")

-- VS Code provides the UI, LSP and git itself: only the editing plugins load there
local plugins = vim.list_extend({}, require("plugins.common"))
if not vim.g.vscode then
  vim.list_extend(plugins, require("plugins.standalone"))
end

require("lazy").setup(plugins, {
  rocks = { enabled = false }, -- ไม่มี plugin ไหนใช้ luarocks (กัน checkhealth error เรื่อง hererocks)
})
