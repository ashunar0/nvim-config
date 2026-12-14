return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    -- 見出しは背景を塗らず、kanagawa-dragon の暖色の文字で示す
    local fg = "#c4b28a" -- dragonYellow
    for i = 1, 6 do
      vim.api.nvim_set_hl(0, "RenderMarkdownH" .. i .. "Bg", {})
      vim.api.nvim_set_hl(0, "RenderMarkdownH" .. i, { fg = fg, bold = true })
    end

    require("render-markdown").setup({
      preset = "obsidian",
      heading = {
        position = "inline",
        left_pad = 0,
        left_margin = 0,
        width = "block",
      },
    })
  end,
}
