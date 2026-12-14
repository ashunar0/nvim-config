-- ノーマルモードでは英字入力にし、挿入モードに入ったら元の入力方式に戻す。
-- 日本語入力のままでもノーマルモードのキー（e や Space p）が効くようにするため。
-- 入力方式の切り替えには macism（~/.local/bin/macism）を使う
if vim.fn.executable("macism") == 0 then
  return
end

local ABC = "com.apple.keylayout.ABC"
local saved = ABC -- 挿入モードを抜けたときの入力方式

local function current()
  return vim.trim(vim.fn.system({ "macism" }))
end

local function switch(id)
  vim.fn.jobstart({ "macism", id }, { detach = true })
end

local group = vim.api.nvim_create_augroup("ime_switch", { clear = true })

-- 挿入モードを抜けたら、いまの入力方式を覚えて英字にする
vim.api.nvim_create_autocmd("InsertLeave", {
  group = group,
  callback = function()
    saved = current()
    if saved ~= ABC then
      switch(ABC)
    end
  end,
})

-- 挿入モードに入ったら、覚えておいた入力方式に戻す
vim.api.nvim_create_autocmd("InsertEnter", {
  group = group,
  callback = function()
    if saved ~= ABC then
      switch(saved)
    end
  end,
})

-- 起動したときと、ほかのタブから戻ってきたとき（ノーマルモードなら）は英字にする
vim.api.nvim_create_autocmd({ "VimEnter", "FocusGained" }, {
  group = group,
  callback = function()
    if vim.fn.mode() ~= "i" and current() ~= ABC then
      switch(ABC)
    end
  end,
})
