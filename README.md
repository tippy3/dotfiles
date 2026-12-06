# dotfiles

### git clone

まずはSSHキーを生成し、GitHubの`Authentication keys`と`Signing keys`の両方に登録する。

```zsh
curl -sf https://raw.githubusercontent.com/tippy3/dotfiles/main/init_github.sh | sh -
```

それを使ってこのリポジトリをcloneする。

```zsh
cd ~/Documents/tippy3
git clone git@github.com:tippy3/dotfiles.git
cd dotfiles
```

`claude/`と`private/`は個人情報を含むのでgit管理していない。自力でコピーする。

### 各スクリプトの使い方

```zsh
# macOSの設定
./defaults.sh
# シンボリックリンクの作成
./create_link.sh
```

### Homebrew (.Brewfile)

```zsh
# Homebrewのインストール
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# ~/.Brewfileにあるものをすべてinstall
alias bb='brew bundle --global'
bb -v
#  ~/.Brewfileにないものをすべてuninstall
bb cleanup -f
# アップデートのチェック
bb check
```

### asdf (.tool-versions)

```zsh
# 最初に.tool-versionsに書く
# .tool-versionsにあるものをすべてinstall
asdf install
# pluginがない場合はinstallが必要
asdf plugin add kubectl
# pluginの検索
asdf plugin list all | grep kubectl
# pluginのアップデート
asdf plugin update --all
# バージョンの検索
asdf list all kubectl
```

### その他メモ

- VSCodeの設定は公式の同期機能を使用
  - https://code.visualstudio.com/docs/editor/settings-sync
  - GitHubアカウントを使用
- Claudeのシンボリックリンクは手動で作成が必要
  - `mkdir ~/.claude`
  - `ln -sf "$(pwd)/claude/claude-settings.json" ~/.claude/settings.json`
  - `ln -sf "$(pwd)/claude/CLAUDE.md" ~/.claude/CLAUDE.md`
