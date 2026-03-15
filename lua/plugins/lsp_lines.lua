-- Neovim 0.11+ ネイティブ virtual_lines を使用（lsp_lines.nvim 不要）
-- トグルキーマップだけ定義
vim.keymap.set({ "n", "v" }, "<Leader>l", function()
  local current = vim.diagnostic.config().virtual_lines
  vim.diagnostic.config({ virtual_lines = not current })
end, { desc = "Toggle diagnostic virtual lines" })

return {}
