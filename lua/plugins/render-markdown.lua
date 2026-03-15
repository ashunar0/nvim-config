return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    -- Kanagawa-wave に合う控えめな統一背景色
    local bg = "#2A2A37" -- sumiInk4 (kanagawa の少し明るい背景)
    local fg = "#DCD7BA" -- fujiWhite
    for i = 1, 6 do
      vim.api.nvim_set_hl(0, "RenderMarkdownH" .. i .. "Bg", { bg = bg })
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
