#!/bin/bash

echo "🚀 Setting up dotfiles..."

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# setup.shを持つディレクトリを検索
for setup_dir in $(find "$DOTFILES_DIR" -mindepth 2 -name "setup.sh" -exec dirname {} \;); do
    dir_name="$(basename "$setup_dir")"
    setup_script="$setup_dir/setup.sh"
    
    echo ""
    echo "📁 Setting up $dir_name..."
    
    # 実行権限を付与
    chmod +x "$setup_script"
    
    (cd "$setup_dir" && ./setup.sh) && echo "✅ $dir_name completed!" || echo "❌ $dir_name failed!"
done

echo ""
echo "🎉 All setup completed!"
