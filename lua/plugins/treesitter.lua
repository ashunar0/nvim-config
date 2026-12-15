return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    -- 入っていない解析器だけインストールする（ビルドに tree-sitter CLI が必要）
    require("nvim-treesitter").install({
      "bash", "c", "diff", "html", "javascript", "jsdoc", "json", "lua", "luadoc", "luap",
      "markdown", "markdown_inline", "printf", "python", "query", "regex", "toml", "tsx",
      "typescript", "vim", "vimdoc", "xml", "yaml",
    })

    -- main ブランチは自動で動かないので、ファイルを開いたときに treesitter を動かす。
    -- 解析器が入っていない言語では失敗するので pcall で無視する
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
