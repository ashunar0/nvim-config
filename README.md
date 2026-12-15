# nvim-config

macOS のターミナルで使う Neovim の設定。プラグインは lazy.nvim、LSP は mason で管理する。

## 別の Mac で使う

[Homebrew](https://brew.sh/ja/) と Command Line Tools（`xcode-select --install`）をインストールしてから、次を実行する。

```sh
# 既に設定がある場合は、先に退避する
[ -e ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.bak-$(date +%Y%m%d-%H%M%S)

git clone https://github.com/ashunar0/nvim-config.git ~/.config/nvim
~/.config/nvim/setup.sh
```

`setup.sh` がインストールするもの（インストール済みのものは飛ばす）:

| 種類 | 内容 |
|---|---|
| Homebrew | `neovim`（0.12 以上が必要）、`ripgrep`、`fd`、`tree-sitter-cli`。npm がなければ `node` も |
| フォント | Moralerspace HW、Symbols Nerd Font |
| 日本語入力の切り替え | `macism` v4.0.0（`~/.local/bin/macism`） |
| プラグイン | `lazy-lock.json` に記録されたバージョン |
| 構文ハイライト | treesitter の parser |
| LSP | TypeScript、Lua、Astro |

最後に手動で設定するもの:

- ターミナルのフォントを **Moralerspace Neon HW** にする（Rex は Settings → Terminal → Typography。文字サイズは 12、行の高さは +25%）
- `~/.local/bin` に PATH が通っていないと表示された場合は、案内された行を `~/.zshrc` に追加する
- 初回に macOS の許可を求められた場合は、許可する（入力方式の切り替えに使う）

## 動作確認

1. `nvim` を起動すると、起動画面にショートカットと最近開いたファイルが表示される
2. `Space p` でファイル検索、`Space g` で全文検索が開く
3. `.ts` ファイルを開いて `K` を押すと、型の説明が表示される
4. 日本語入力のまま挿入モードを抜けると、英字入力に切り替わる

表示や動作がおかしいときは、`:checkhealth`、`:Lazy`、`:Mason` で確認する。

## 補足

- `~/brain` がない Mac では、Obsidian のプラグインを読み込まない
- LSP がフォーマットに対応しているファイルは、保存時に自動で整形される

## 更新を取り込む

```sh
cd ~/.config/nvim && git pull && nvim --headless '+Lazy! restore' +qa
```
