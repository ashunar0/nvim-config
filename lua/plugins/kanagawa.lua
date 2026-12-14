return {
  {
    "rebelot/kanagawa.nvim",
    lazy = false,      -- 起動時に必ず読み込む
    priority = 1000,   -- 他のUI系より先に適用
    config = function()
      require("kanagawa").setup({
        compile = false,
        undercurl = true,
        commentStyle = { italic = true },
        keywordStyle = { italic = true },
        statementStyle = { bold = true },
        transparent = false, -- 透明にしたいなら true
        dimInactive = false,
        terminalColors = true,
        colors = {
          -- 行番号の列を本文と同じ背景にする
          theme = { all = { ui = { bg_gutter = "none" } } },
        },
      })

      -- vim.cmd("colorscheme kanagawa-wave")
      vim.cmd("colorscheme kanagawa-dragon")
      -- vim.cmd("colorscheme kanagawa-lotus")
    end,
  },
}

