#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Restoring dotfiles configurations to your system..."

# Helper function to safely copy files
safe_copy() {
    local src="$1"
    local dest="$2"
    local dest_dir
    dest_dir="$(dirname "$dest")"
    mkdir -p "$dest_dir"

    if [ -f "$dest" ] && [ ! -L "$dest" ]; then
        cp "$dest" "${dest}.bak" 2>/dev/null || true
    fi
    cp -r "$src" "$dest"
}

# 1. Fish Shell
echo "  -> Restoring Fish configurations..."
mkdir -p ~/.config/fish
safe_copy "$DOTFILES_DIR/fish/config.fish" ~/.config/fish/config.fish
safe_copy "$DOTFILES_DIR/fish/fish_plugins" ~/.config/fish/fish_plugins

for dir in conf.d functions themes completions; do
    if [ -d "$DOTFILES_DIR/fish/$dir" ]; then
        mkdir -p "$HOME/.config/fish/$dir"
        cp -rf "$DOTFILES_DIR/fish/$dir/"* "$HOME/.config/fish/$dir/" 2>/dev/null || true
    fi
done

# 2. Kitty Terminal
echo "  -> Restoring Kitty configuration..."
mkdir -p ~/.config/kitty
safe_copy "$DOTFILES_DIR/kitty/kitty.conf" ~/.config/kitty/kitty.conf

# 3. Starship Prompt
echo "  -> Restoring Starship configuration..."
safe_copy "$DOTFILES_DIR/starship/starship.toml" ~/.config/starship.toml

# 4. Fastfetch
echo "  -> Restoring Fastfetch layout..."
mkdir -p ~/.config/fastfetch
safe_copy "$DOTFILES_DIR/fastfetch/config.jsonc" ~/.config/fastfetch/config.jsonc

# 5. Antigravity IDE & VS Code
echo "  -> Restoring IDE settings and snippets..."
mkdir -p "$HOME/.config/Antigravity IDE/User"
safe_copy "$DOTFILES_DIR/antigravity-ide/settings.json" "$HOME/.config/Antigravity IDE/User/settings.json"
if [ -d "$DOTFILES_DIR/antigravity-ide/snippets" ]; then
    mkdir -p "$HOME/.config/Antigravity IDE/User/snippets"
    cp -rf "$DOTFILES_DIR/antigravity-ide/snippets/"* "$HOME/.config/Antigravity IDE/User/snippets/" 2>/dev/null || true
fi

mkdir -p "$HOME/.config/Code/User"
safe_copy "$DOTFILES_DIR/vscode/settings.json" "$HOME/.config/Code/User/settings.json"
if [ -d "$DOTFILES_DIR/vscode/snippets" ]; then
    mkdir -p "$HOME/.config/Code/User/snippets"
    cp -rf "$DOTFILES_DIR/vscode/snippets/"* "$HOME/.config/Code/User/snippets/" 2>/dev/null || true
fi

# 6. Global Agent Rules & Skills
echo "  -> Restoring Agent rules and skills..."
mkdir -p "$HOME/.gemini/config/skills"
if [ -d "$DOTFILES_DIR/agent-rules/skills" ]; then
    cp -rf "$DOTFILES_DIR/agent-rules/skills/"* "$HOME/.gemini/config/skills/" 2>/dev/null || true
fi

# 7. Desktop & System Tweaks
echo "  -> Restoring Desktop tweaks..."
mkdir -p ~/.config/gtk-3.0 ~/.config/gtk-4.0 ~/.config/touchegg ~/.config/tiling-assistant
[ -f "$DOTFILES_DIR/desktop/gtk-3.0/bookmarks" ] && safe_copy "$DOTFILES_DIR/desktop/gtk-3.0/bookmarks" ~/.config/gtk-3.0/bookmarks
[ -f "$DOTFILES_DIR/desktop/mimeapps.list" ] && safe_copy "$DOTFILES_DIR/desktop/mimeapps.list" ~/.config/mimeapps.list
[ -f "$DOTFILES_DIR/desktop/tiling-assistant/tiledSessionRestore2.json" ] && safe_copy "$DOTFILES_DIR/desktop/tiling-assistant/tiledSessionRestore2.json" ~/.config/tiling-assistant/tiledSessionRestore2.json

echo "==> All dotfiles restored successfully as standalone files!"
