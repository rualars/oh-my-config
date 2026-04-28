-- Docs: https://neovim.io/doc/user/options.html
-- LazyVim options: https://lazyvim.org/configuration/general
-- Platform-specific options
local os = vim.loop.os_uname().sysname
local is_wsl = os == "Linux"
	and vim.fn.filereadable("/proc/version") == 1
	and vim.fn.system("grep -qi microsoft /proc/version; echo $?"):gsub("\n", "") == "0"

if os == "Darwin" then
  require("config.platform.macos")
elseif is_wsl then
  require("config.platform.wsl2")
else
  require("config.platform.linux")
end

-- 默认关闭拼写检查，需要时用 <leader>us 临时开启
vim.opt.spell = false
vim.opt.spelllang = { "en", "cjk" }

-- Java LSP 使用的 JDK 路径，jdtls 要求 JDK 21+
-- 在 ~/.zshrc.local 中设置：export JDTLS_JDK_HOME=/path/to/jdk21+
vim.g.java_jdk_home = vim.env.JDTLS_JDK_HOME
