-- Docs: https://neovim.io/doc/user/autocmd.html
-- LazyVim autocmds: https://lazyvim.org/configuration/general

-- 自定义自动命令，在 VeryLazy 事件后自动加载
-- 使用 vim.api.nvim_create_autocmd 添加

-- LazyVim 会在某些文件类型下自动开启 spell，这里强制关闭
-- 需要时用 <leader>us 临时开启
vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt_local.spell = false
  end,
})

