# dotfiles 🏠

個人用の設定ファイル管理リポジトリです。シンボリックリンクを使用して複数のマシン間で設定を同期します。

## 📁 ディレクトリ構成

```
~/dotfiles/
├── vscode/
│   ├── keybindings.json    # VS Codeキーボードショートカット
│   ├── settings.json       # VS Code設定
│   └── setup.sh           # VS Codeセットアップスクリプト
├── zsh/
│   ├── .zshrc
│   └── setup.sh
├── git/
│   ├── .gitconfig
│   └── setup.sh
├── setup.sh               # 全体のメインセットアップスクリプト
└── README.md
```

## 🚀 セットアップ方法

### 新しいマシンでの初回セットアップ

```bash
# リポジトリをクローン
git clone https://github.com/yourusername/dotfiles.git ~/dotfiles

# dotfilesディレクトリに移動
cd ~/dotfiles

# 実行権限を付与
chmod +x setup.sh

# 全ての設定を一括セットアップ
./setup.sh
```

### 個別セットアップ

特定の設定のみをセットアップしたい場合：

```bash
cd ~/dotfiles/vscode
chmod +x setup.sh
./setup.sh
```

## ⚙️ 含まれる設定

### VS Code
- **キーボードショートカット**: `Ctrl + P` で左のタブに移動
- **エディター設定**: フォント、テーマ、拡張機能設定など

### Zsh
- シェル設定とエイリアス

### Git
- ユーザー情報とGit設定

## 🔧 設定の追加方法

1. 新しい設定用ディレクトリを作成
```bash
mkdir ~/dotfiles/newapp
```

2. 設定ファイルを配置
```bash
cp ~/.newapprc ~/dotfiles/newapp/
```

3. setup.shを作成
```bash
cat > ~/dotfiles/newapp/setup.sh << 'EOF'
#!/bin/bash
echo "Setting up NewApp..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# バックアップ
if [ -f "$HOME/.newapprc" ]; then
    mv "$HOME/.newapprc" "$HOME/.newapprc.backup_$TIMESTAMP"
    echo "📦 Backed up .newapprc"
fi

# シンボリックリンク作成
ln -sf "$SCRIPT_DIR/.newapprc" "$HOME/.newapprc"
echo "✅ NewApp setup completed!"
EOF
```

4. 実行権限を付与
```bash
chmod +x ~/dotfiles/newapp/setup.sh
```

5. メインのsetup.shが自動的に新しい設定を検出します

## 🛡️ バックアップについて

- 既存の設定ファイルは自動的にタイムスタンプ付きでバックアップされます
- 例: `keybindings.json.backup_20241201_143025`
- 複数回実行してもバックアップは上書きされません

## 🔄 設定の更新

設定を変更した後：

```bash
cd ~/dotfiles
git add .
git commit -m "Update VS Code keybindings"
git push
```

他のマシンで更新を反映：

```bash
cd ~/dotfiles
git pull
# 必要に応じて個別のsetup.shを再実行
```

## 📝 Tips

- VS Codeの設定を変更する場合は、シンボリックリンク先のファイル（~/dotfiles/vscode/内）を編集してください
- 新しい設定を追加した場合は、このREADMEも更新してください
- バックアップファイルは定期的にクリーンアップすることをお勧めします

## 🆘 トラブルシューティング

### シンボリックリンクが作成されない
```bash
# 既存ファイルを手動削除
rm ~/.target_file
# setup.shを再実行
./setup.sh
```

### 権限エラー
```bash
# スクリプトに実行権限を付与
chmod +x setup.sh
chmod +x */setup.sh
```

---

## 📄 ライセンス

MIT License
