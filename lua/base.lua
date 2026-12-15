-- https://vimdoc.sourceforge.net/htmldoc/options.html
-- https://neovim.io/doc/user/quickref.html#option-list
local opt = vim.o
local g = vim.g
local api = vim.api
local diagnostic = vim.diagnostic

opt.encoding = 'utf-8'
opt.number = true
opt.clipboard = "unnamedplus"
opt.list = true
opt.listchars = { tab = "  ", trail = "-", nbsp = "+" } -- タブは空白で表示する
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.autoindent = true
opt.smartindent = true
opt.wrap = false
opt.termguicolors = true
opt.wildmenu = true
opt.ruler = true
opt.smartcase = true
opt.showmatch = true
opt.updatetime = 250
opt.winblend = 10

-- mapleader
g.mapleader = ' '
g.maplocalleader = "\\"

-- autocmd
-- https://github.com/neovim/nvim-lspconfig/wiki/UI-Customization#show-line-diagnostics-automatically-in-hover-window
-- https://www.reddit.com/r/neovim/comments/oiyrvp/is_there_a_way_to_make_lsp_inline_diagnostic/
api.nvim_create_autocmd("CursorHold", {
  group = api.nvim_create_augroup("float_diagnostic", { clear = true }),
  callback = function ()
    diagnostic.open_float(nil, {focus=false})
  end
})

-- md は長い行を画面の幅で折り返す。単語の途中では切らず、折り返した行も字下げをそろえる
api.nvim_create_autocmd("FileType", {
  group = api.nvim_create_augroup("markdown_wrap", { clear = true }),
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
    -- 折り返した行の中でも、見た目の 1 行ずつ上下に動く
    vim.keymap.set({ "n", "x" }, "j", "gj", { buffer = true })
    vim.keymap.set({ "n", "x" }, "k", "gk", { buffer = true })
  end,
})
