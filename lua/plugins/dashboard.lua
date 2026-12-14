return {
  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      -- dashboard はプロジェクトを LSP からしか記録しないので、
      -- git リポジトリの中で起動したときは、そのリポジトリを終了時に自分で記録する
      vim.api.nvim_create_autocmd("VimLeavePre", {
        group = vim.api.nvim_create_augroup("dashboard_record_project", { clear = true }),
        callback = function()
          local root = vim.fs.root(vim.fn.getcwd(), ".git")
          if not root then
            return
          end
          local path = vim.fn.stdpath("cache") .. "/dashboard/cache"
          local ok, list = pcall(dofile, path)
          list = (ok and type(list) == "table") and list or {}
          list = vim.tbl_filter(function(dir)
            return dir ~= root
          end, list)
          table.insert(list, root) -- 新しいものを末尾に置く（dashboard の読み方に合わせる）
          list = vim.list_slice(list, math.max(1, #list - 9))
          vim.fn.mkdir(vim.fs.dirname(path), "p")
          vim.fn.writefile({ "return " .. vim.inspect(list) }, path)
        end,
      })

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
            { desc = " Config", group = "Label", key = "c", action = "Telescope find_files cwd=~/.config/nvim" },
            { desc = "󰒲 Lazy", group = "Label", key = "u", action = "Lazy" },
            { desc = " Quit", group = "Label", key = "q", action = "qa" },
          },
          packages = { enable = false },
          project = {
            enable = true,
            limit = 5,
            label = " Recent projects",
            -- そのディレクトリに移ってからファイル検索を開く
            action = function(path)
              vim.cmd.cd(path)
              vim.cmd("Telescope find_files")
            end,
          },
          -- 起動したディレクトリの中で最近開いたファイルだけを出す
          mru = { enable = true, limit = 8, cwd_only = true, label = " Recent files" },
          footer = {},
        },
      }
    end,
  },
}
