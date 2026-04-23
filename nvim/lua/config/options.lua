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
