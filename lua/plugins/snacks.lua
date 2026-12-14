-- ダッシュボードに出すショートカット（表示用）
local shortcuts = {
  { icon = "\u{f002}", desc = "Find", key = "f" },
  { icon = "\u{f0f6}", desc = "Grep", key = "g" },
  { icon = "\u{f013}", desc = "Config", key = "c" },
  { icon = "\u{f04b2}", desc = "Lazy", key = "u" },
  { icon = "\u{f08b}", desc = "Quit", key = "q" },
}

-- 「 Find[f]   Grep[g] ...」の 1 行を組み立てる
local function shortcut_line()
  local text = {}
  for i, s in ipairs(shortcuts) do
    if i > 1 then
      table.insert(text, { "   " })
    end
    table.insert(text, { s.icon .. " ", hl = "SnacksDashboardIcon" })
    table.insert(text, { s.desc, hl = "SnacksDashboardDesc" })
    table.insert(text, { "[" .. s.key .. "]", hl = "SnacksDashboardKey" })
  end
  return text
end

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
      },
      sections = {
        { section = "header" },
        -- ショートカットは横一列に見せる。キー自体は下の hidden の項目で割り当てる
        { text = shortcut_line(), align = "center", padding = 2 },
        { key = "f", action = ":Telescope find_files", hidden = true },
        { key = "g", action = ":Telescope live_grep", hidden = true },
        { key = "c", action = ":Telescope find_files cwd=~/.config/nvim", hidden = true },
        { key = "u", action = ":Lazy", hidden = true },
        { key = "q", action = ":qa", hidden = true },
        -- 起動したディレクトリの中で最近開いたファイル
        { icon = "\u{f15b} ", title = "Recent files", section = "recent_files", cwd = true, limit = 8, indent = 2, padding = 2 },
        -- 最近開いたファイルから見つけた git リポジトリ。選ぶとそこに移ってファイル検索を開く
        {
          icon = "\u{f07b} ",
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
