#!/bin/bash

VSCODE_DIR="$HOME/Library/Application Support/Windsurf/User"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# VS Windsurf設定ディレクトリが存在しない場合は作成
mkdir -p "$VSCODE_DIR"

# dotfiles側にファイルがない場合は空ファイルを作成
[ ! -f "$SCRIPT_DIR/keybindings.json" ] && touch "$SCRIPT_DIR/keybindings.json" && echo "📝 Created empty keybindings.json"
[ ! -f "$SCRIPT_DIR/settings.json" ] && touch "$SCRIPT_DIR/settings.json" && echo "📝 Created empty settings.json"

# 既存ファイルのバックアップ
if [ -f "$VSCODE_DIR/keybindings.json" ]; then
    backup_file="$VSCODE_DIR/keybindings.json.backup_$TIMESTAMP"
    mv "$VSCODE_DIR/keybindings.json" "$backup_file"
    echo "📦 Backed up keybindings.json to $(basename "$backup_file")"
fi

if [ -f "$VSCODE_DIR/settings.json" ]; then
    backup_file="$VSCODE_DIR/settings.json.backup_$TIMESTAMP"
    mv "$VSCODE_DIR/settings.json" "$backup_file"
    echo "📦 Backed up settings.json to $(basename "$backup_file")"
fi

# シンボリックリンク作成
echo "🔗 Creating symbolic links..."
ln -sf "$SCRIPT_DIR/keybindings.json" "$VSCODE_DIR/keybindings.json"
echo "   ✓ keybindings.json linked"

ln -sf "$SCRIPT_DIR/settings.json" "$VSCODE_DIR/settings.json"
echo "   ✓ settings.json linked"

# シンボリックリンクの確認
echo ""
echo "🔍 Link verification:"
ls -la "$VSCODE_DIR/keybindings.json"
ls -la "$VSCODE_DIR/settings.json"
