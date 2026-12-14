return {
  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      vim.api.nvim_set_hl(0, "DashboardHeader", {
        fg = "#b6927b", -- dragonOrange
      })

      require("dashboard").setup {
        theme = "hyper",
        -- 最近開いたファイルは 1, 2, 3... のキーで開く
        shortcut_type = "number",
        config = {
          header = {
            "",
            "",
            "",
            "",
            "███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
            "████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
            "██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
            "██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
            "██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
            "╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
            "",
          },
          shortcut = {
            { desc = " Find", group = "Label", key = "f", action = "Telescope find_files" },
            { desc = " Grep", group = "Label", key = "g", action = "Telescope live_grep" },
            { desc = " Quit", group = "Label", key = "q", action = "qa" },
          },
          packages = { enable = false },
          project = { enable = false },
          -- 起動したディレクトリの中で最近開いたファイルだけを出す
          mru = { enable = true, limit = 8, cwd_only = true, label = " Recent files" },
          footer = {},
        },
      }
    end,
  },
}
