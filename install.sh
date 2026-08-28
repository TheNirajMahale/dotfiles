#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Setting up symlinks from $DOTFILES_DIR ..."

# Fish
mkdir -p ~/.config/fish
ln -sf "$DOTFILES_DIR/fish/config.fish" ~/.config/fish/config.fish
ln -sf "$DOTFILES_DIR/fish/fish_plugins" ~/.config/fish/fish_plugins
for dir in conf.d functions themes completions; do
    if [ -d "$DOTFILES_DIR/fish/$dir" ]; then
        mkdir -p "$HOME/.config/fish/$dir"
        cp -rsf "$DOTFILES_DIR/fish/$dir/"* "$HOME/.config/fish/$dir/" 2>/dev/null || true
    fi
done

# Kitty
mkdir -p ~/.config/kitty
ln -sf "$DOTFILES_DIR/kitty/kitty.conf" ~/.config/kitty/kitty.conf

# Starship
ln -sf "$DOTFILES_DIR/starship/starship.toml" ~/.config/starship.toml

# Fastfetch
mkdir -p ~/.config/fastfetch
ln -sf "$DOTFILES_DIR/fastfetch/config.jsonc" ~/.config/fastfetch/config.jsonc

# Antigravity IDE
mkdir -p "$HOME/.config/Antigravity IDE/User"
ln -sf "$DOTFILES_DIR/antigravity-ide/settings.json" "$HOME/.config/Antigravity IDE/User/settings.json"
if [ -d "$DOTFILES_DIR/antigravity-ide/snippets" ]; then
    mkdir -p "$HOME/.config/Antigravity IDE/User/snippets"
    cp -rsf "$DOTFILES_DIR/antigravity-ide/snippets/"* "$HOME/.config/Antigravity IDE/User/snippets/" 2>/dev/null || true
fi

# VS Code
mkdir -p "$HOME/.config/Code/User"
ln -sf "$DOTFILES_DIR/vscode/settings.json" "$HOME/.config/Code/User/settings.json"
if [ -d "$DOTFILES_DIR/vscode/snippets" ]; then
    mkdir -p "$HOME/.config/Code/User/snippets"
    cp -rsf "$DOTFILES_DIR/vscode/snippets/"* "$HOME/.config/Code/User/snippets/" 2>/dev/null || true
fi

# Agent Rules & Skills
mkdir -p "$HOME/.gemini/config/skills"
cp -rsf "$DOTFILES_DIR/agent-rules/skills/"* "$HOME/.gemini/config/skills/" 2>/dev/null || true

# Desktop Tweaks
mkdir -p ~/.config/gtk-3.0 ~/.config/gtk-4.0 ~/.config/touchegg ~/.config/tiling-assistant
[ -f "$DOTFILES_DIR/desktop/gtk-3.0/bookmarks" ] && ln -sf "$DOTFILES_DIR/desktop/gtk-3.0/bookmarks" ~/.config/gtk-3.0/bookmarks
[ -f "$DOTFILES_DIR/desktop/mimeapps.list" ] && ln -sf "$DOTFILES_DIR/desktop/mimeapps.list" ~/.config/mimeapps.list
[ -f "$DOTFILES_DIR/desktop/tiling-assistant/tiledSessionRestore2.json" ] && ln -sf "$DOTFILES_DIR/desktop/tiling-assistant/tiledSessionRestore2.json" ~/.config/tiling-assistant/tiledSessionRestore2.json

echo "==> Dotfiles setup completed successfully!"
