-- Cursor / VSCode で起動しているか
if vim.g.vscode then
  -- ===== Cursor 用 =====

  -- 最低限の設定だけ
  vim.opt.number = true
  vim.opt.relativenumber = true

  -- VSCode で使うキーマップだけ
  -- 例: jj で ESC
  vim.keymap.set("i", "jj", "<Esc>", { silent = true })

  return
end

-- ===== ターミナル Neovim 用 =====
require("base")
require("keymaps")
require("ime")
require("config.lazy")

