-- Java LSP 配置
-- nvim-jdtls 文档: https://github.com/mfussenegger/nvim-jdtls
-- JDK 路径在 lua/config/platform/*.lua 中配置（vim.g.java_jdk_home）
return {
  "mfussenegger/nvim-jdtls",
  opts = function(_, opts)
    local jdk_home = vim.g.java_jdk_home
    local cmd = { vim.fn.stdpath("data") .. "/mason/packages/jdtls/bin/jdtls" }

    if jdk_home and jdk_home ~= "" then
      vim.list_extend(cmd, { "--java-executable", jdk_home .. "/bin/java" })
    else
      vim.notify(
        "[java.lua] vim.g.java_jdk_home 未配置，jdtls 将使用系统默认 java\n"
          .. "请在 nvim/lua/config/platform/<os>.lua 中设置 vim.g.java_jdk_home",
        vim.log.levels.WARN
      )
    end

    -- 补充 lombok 支持（LazyVim 默认逻辑，因覆盖 cmd 后需手动补回）
    local lombok_jar = vim.fn.stdpath("data") .. "/mason/packages/jdtls/lombok.jar"
    if vim.fn.filereadable(lombok_jar) == 1 then
      table.insert(cmd, "--jvm-arg=-javaagent:" .. lombok_jar)
    else
      vim.notify(
        "[java.lua] lombok.jar 未找到，lombok 注解将不被解析\n路径: " .. lombok_jar,
        vim.log.levels.WARN
      )
    end

    opts.cmd = cmd
    return opts
  end,
}
