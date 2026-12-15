#!/usr/bin/env bash
# この Neovim 設定に必要なものをインストールする（macOS 用）。何度実行してもよい。
set -euo pipefail

config="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
here="$(cd "$(dirname "$0")" && pwd -P)"
if [ "$here" != "$(cd "$config" 2>/dev/null && pwd -P)" ]; then
  echo "エラー: このリポジトリを $config に clone してから実行してください。" >&2
  exit 1
fi
if ! command -v brew >/dev/null 2>&1; then
  echo "エラー: Homebrew が見つかりません。https://brew.sh/ja/ の手順でインストールしてください。" >&2
  exit 1
fi
if ! xcode-select -p >/dev/null 2>&1; then
  echo "エラー: Command Line Tools が必要です。xcode-select --install を実行してください。" >&2
  exit 1
fi

echo "== コマンドラインツール"
for f in neovim ripgrep fd tree-sitter-cli; do
  brew list --versions "$f" >/dev/null 2>&1 || brew install "$f"
done
# LSP のインストールと実行に Node.js を使う。ほかの方法で入れてある場合はそのまま使う
command -v npm >/dev/null 2>&1 || brew install node
if ! nvim --headless -u NONE '+if !has("nvim-0.12") | cquit | endif' +qa 2>/dev/null; then
  echo "エラー: Neovim 0.12 以上が必要です。brew upgrade neovim を実行してください。" >&2
  exit 1
fi

echo "== フォント"
for c in font-moralerspace-hw font-symbols-only-nerd-font; do
  brew list --cask "$c" >/dev/null 2>&1 || brew install --cask "$c"
done

echo "== macism（日本語入力の切り替え）"
if command -v macism >/dev/null 2>&1; then
  echo "インストール済み: $(command -v macism)"
else
  case "$(uname -m)" in
    arm64) arch=arm64; sum=36f367a206ce475840afed51fba0f9d286871cbb88cd2299f21801776bbf788b ;;
    *) arch=x86_64; sum=b3a7dabc4ba49a51beab999d9ee8cc10bdeb3e0c5978a9cf917dd15a8e9147b5 ;;
  esac
  tmp=$(mktemp -d)
  curl -fsSL -o "$tmp/macism" "https://github.com/laishulu/macism/releases/download/v4.0.0/macism-$arch"
  echo "$sum  $tmp/macism" | shasum -a 256 -c - >/dev/null
  mkdir -p "$HOME/.local/bin"
  install -m 755 "$tmp/macism" "$HOME/.local/bin/macism"
  rm -rf "$tmp"
  echo "配置: ~/.local/bin/macism"
  case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) echo "注意: ~/.zshrc に次の行を追加してください: export PATH=\"\$HOME/.local/bin:\$PATH\"" ;;
  esac
fi

echo "== プラグイン（lazy-lock.json のバージョン）"
# lazy.nvim 自体も記録されたバージョンでそろえる（そろえないと lazy-lock.json に差分が出る）
lazy="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/lazy/lazy.nvim"
if [ ! -d "$lazy" ]; then
  commit=$(sed -nE 's/.*"lazy\.nvim":.*"commit": "([0-9a-f]+)".*/\1/p' "$here/lazy-lock.json")
  git clone -q --filter=blob:none https://github.com/folke/lazy.nvim.git "$lazy"
  git -C "$lazy" checkout -q "$commit"
fi
nvim --headless '+Lazy! restore' +qa >/dev/null 2>&1

echo "== 構文ハイライト用の parser"
nvim --headless -c 'lua require("nvim-treesitter").install({
  "bash", "c", "diff", "html", "javascript", "jsdoc", "json", "lua", "luadoc", "luap",
  "markdown", "markdown_inline", "printf", "python", "query", "regex", "toml", "tsx",
  "typescript", "vim", "vimdoc", "xml", "yaml" }):wait(600000)' +qa >/dev/null 2>&1

echo "== LSP"
mason="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/mason/bin"
for pair in typescript-language-server:typescript-language-server lua-language-server:lua-language-server astro-language-server:astro-ls; do
  [ -x "$mason/${pair#*:}" ] ||
    nvim --headless '+Lazy! load mason-lspconfig.nvim' "+MasonInstall ${pair%%:*}" +qa >/dev/null 2>&1 || true
done

echo "== 確認"
failed=0
check() { if [ -e "$2" ]; then echo "OK: $1"; else echo "NG: $1" >&2; failed=1; fi; }
data="${XDG_DATA_HOME:-$HOME/.local/share}/nvim"
check "プラグイン" "$data/lazy/kanagawa.nvim"
check "parser (typescript)" "$data/site/parser/typescript.so"
check "parser (markdown)" "$data/site/parser/markdown.so"
check "LSP (TypeScript)" "$mason/typescript-language-server"
check "LSP (Lua)" "$mason/lua-language-server"
check "LSP (Astro)" "$mason/astro-ls"
if [ "$failed" = 1 ]; then
  echo "一部のインストールに失敗しました。nvim を起動し、:Lazy / :Mason / :checkhealth で内容を確認してください。" >&2
  exit 1
fi
echo "完了しました。ターミナルのフォントを Moralerspace Neon HW に設定してください。"
