return {
  "akinsho/bufferline.nvim",
  keys = {
    -- 覆盖 LazyVim 默认的 bl/br，改为 bh/bl 更符合 hjkl 方向习惯
    { "<leader>bh", "<cmd>BufferLineCloseLeft<cr>",  desc = "Delete Buffers to the Left" },
    { "<leader>bl", "<cmd>BufferLineCloseRight<cr>", desc = "Delete Buffers to the Right" },
    { "<leader>br", false }, -- 禁用原来的 br
  },
}
