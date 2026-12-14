return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    -- snacks の機能のうち、いまは dashboard だけを使う
    dashboard = {
      enabled = true,
      width = 80, -- 狭いと長いパスが ~/d/p/a/... のように縮められる
      preset = {
        header = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
        keys = {
          { icon = " ", key = "f", desc = "Find", action = ":Telescope find_files" },
          { icon = " ", key = "g", desc = "Grep", action = ":Telescope live_grep" },
          { icon = " ", key = "c", desc = "Config", action = ":Telescope find_files cwd=~/.config/nvim" },
          { icon = "󰒲 ", key = "u", desc = "Lazy", action = ":Lazy" },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
      },
      sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 2 },
        -- 起動したディレクトリの中で最近開いたファイル
        { icon = " ", title = "Recent files", section = "recent_files", cwd = true, limit = 8, indent = 2, padding = 2 },
        -- 最近開いたファイルから見つけた git リポジトリ。選ぶとそこに移ってファイル検索を開く
        {
          icon = " ",
          title = "Recent projects",
          section = "projects",
          limit = 5,
          indent = 2,
          padding = 2,
          action = function(dir)
            vim.cmd.cd(dir)
            vim.cmd("Telescope find_files")
          end,
        },
      },
    },
  },
  config = function(_, opts)
    require("snacks").setup(opts)
    vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { fg = "#b6927b" }) -- dragonOrange
  end,
}
