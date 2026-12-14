-- LSP 本体は mason で入れ、mason-lspconfig が入っているものを自動で有効にする。
-- 各 LSP の基本の設定は nvim-lspconfig が持っている
return {
  "mason-org/mason-lspconfig.nvim",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "neovim/nvim-lspconfig",
  },
  opts = {
    ensure_installed = { "ts_ls", "lua_ls", "astro" },
    -- mason に前から入っていた stylua は、保存のたびに字下げをタブに変えてしまうので有効にしない
    automatic_enable = { exclude = { "stylua" } },
  },
  config = function(_, opts)
    -- Neovim の設定を書くとき、vim や Snacks を「未定義」と言われないようにする
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          diagnostics = { globals = { "vim", "Snacks" } },
          workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
        },
      },
    })

    require("mason-lspconfig").setup(opts)

    -- Neovim に最初からある LSP のキー（K で説明、grn で名前の変更、gra で修正候補、grr で参照一覧）に、
    -- 定義へ飛ぶ gd だけ足す
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("lsp_keymaps", { clear = true }),
      callback = function(args)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = args.buf, desc = "LSP: 定義へ移動" })
      end,
    })
  end,
}
