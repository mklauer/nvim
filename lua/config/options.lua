-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local config_path = vim.fn.stdpath("config")
vim.g.python3_host_prog = config_path .. "/.venv/bin/python"

-- Disable LazyVim's auto formatting
vim.g.autoformat = false

-- Disable relative numbers
vim.opt.relativenumber = false

-- git-bash sets SHELL=/bin/bash.exe, which breaks nvim-treesitter's `cmd /C ... rmdir /s /q` calls
if vim.fn.has("win32") == 1 then
  vim.opt.shell = vim.fn.executable("pwsh") == 1 and "pwsh" or "cmd.exe"
end
