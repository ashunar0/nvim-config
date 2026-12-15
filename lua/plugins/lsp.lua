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

    -- TypeScript 7 以上は tsserver がなく、ts_ls では動かない。代わりに TypeScript 本体に入っている LSP（tsc）を使う。
    -- どちらを使うかは、プロジェクトに入っている TypeScript のバージョンで決める
    local function uses_ts7(root)
      local file = io.open(vim.fs.joinpath(root, "node_modules/typescript/package.json"))
      if not file then
        return false
      end
      local version = vim.version.parse(vim.json.decode(file:read("*a")).version)
      file:close()
      return version ~= nil and version.major >= 7
    end
    local find_root = vim.lsp.config.ts_ls.root_dir
    vim.lsp.config("ts_ls", {
      root_dir = function(bufnr, on_dir)
        find_root(bufnr, function(root)
          if not uses_ts7(root) then
            on_dir(root)
          end
        end)
      end,
    })
    vim.lsp.config("tsc", {
      cmd = function(dispatchers, config)
        local tsc = vim.fs.joinpath(config.root_dir, "node_modules/.bin/tsc")
        return vim.lsp.rpc.start({ tsc, "--lsp", "--stdio" }, dispatchers)
      end,
      root_dir = function(bufnr, on_dir)
        find_root(bufnr, function(root)
          if uses_ts7(root) then
            on_dir(root)
          end
        end)
      end,
    })
    vim.lsp.enable("tsc")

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
