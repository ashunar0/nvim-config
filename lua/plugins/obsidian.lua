return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  -- vault がない Mac では読み込まない（読み込むと md を開いたときにエラーになる）
  cond = vim.fn.isdirectory(vim.fn.expand("~/brain")) == 1,
  ft = { "markdown" },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
  },
  keys = {
    { "<leader>oo", "<cmd>Obsidian quick_switch<cr>", desc = "Obsidian: find note" },
    { "<leader>og", "<cmd>Obsidian search<cr>", desc = "Obsidian: grep" },
    { "<leader>ot", "<cmd>Obsidian today<cr>", desc = "Obsidian: today" },
    { "<leader>ob", "<cmd>Obsidian backlinks<cr>", desc = "Obsidian: backlinks" },
    { "<leader>ol", "<cmd>Obsidian links<cr>", desc = "Obsidian: links" },
  },
  config = function()
    require("obsidian").setup({
      legacy_commands = false,
      workspaces = {
        {
          name = "brain",
          path = "~/brain",
        },
      },
      daily_notes = {
        folder = "daily/2026",
        date_format = "%Y-%m-%d",
      },
      link = { style = "wiki" },
      new_notes_location = "current_dir",
      -- render-markdown.nvim が UI を担当するので無効化
      ui = { enable = false },
      picker = {
        name = "telescope.nvim",
      },
    })
  end,
}
