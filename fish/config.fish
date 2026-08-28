# Disable default Fish welcome message
set -g fish_greeting

# ==================================================
# ONE-TIME SETUP (run these manually, not on every shell start)
# ==================================================
# Plugin manager — Fisher:
#   curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher
#
# Plugins (installed via Fisher, they wire themselves up via conf.d — nothing
# to source manually below):
#   fisher install jorgebucaran/nvm.fish    # Node version manager, fish-native

# ==================================================
# ENVIRONMENT VARIABLES & PATHS
# ==================================================
# Set Fresh Editor as default editor
set -gx EDITOR fresh
set -gx VISUAL fresh

# Add standard local binaries to PATH
fish_add_path $HOME/.local/bin
fish_add_path $HOME/bin
fish_add_path /usr/local/bin

# Flutter SDK PATH
set -gx FLUTTER_ROOT "$HOME/Workspace/SDKs/flutter"
fish_add_path "$FLUTTER_ROOT/bin"

# Android SDK PATH
set -gx ANDROID_HOME "$HOME/Android/Sdk"
set -gx ANDROID_SDK_ROOT "$ANDROID_HOME"
fish_add_path "$ANDROID_HOME/platform-tools"
fish_add_path "$ANDROID_HOME/cmdline-tools/latest/bin"
fish_add_path "$ANDROID_HOME/emulator"

# Chrome Executable
set -gx CHROME_EXECUTABLE "/usr/bin/google-chrome"

# ==================================================
# FASTFETCH (Runs only in Kitty, not VS Code)
# ==================================================
if status is-interactive; and command -q fastfetch; and test "$TERM_PROGRAM" != "vscode"
    fastfetch
end

# ==================================================
# ALIASES & MODERN TOOL REPLACEMENTS
# ==================================================
alias se="sudoedit"
alias ff="fastfetch"

# APT Package Manager
alias update="sudo apt update && sudo apt upgrade -y"
alias install="sudo apt install"
alias remove="sudo apt remove"

# Better mkdir (always create parents, verbose)
alias mkdir="mkdir -pv"

# Modern LS (Eza with fallback to normal ls)
if command -q eza
    alias ls="eza --icons"
    alias ll="eza -lah --icons"
    alias la="eza -a --icons"
    alias l="eza --icons"
else
    alias ls="ls --color=auto"
    alias ll="ls -lah --color=auto"
    alias la="ls -A --color=auto"
    alias l="ls -CF --color=auto"
end

# Modern CAT (Bat with syntax highlighting)
# Ubuntu/Debian package the binary as `batcat`, not `bat`, due to a name
# clash with an existing package. This aliases `cat` either way, and also
# symlinks a real `bat` command into ~/.local/bin so `bat -A file` etc. work
# too (harmless no-op if bat/batcat isn't installed).
if command -q batcat
    alias cat="batcat --paging=never"
    if not command -q bat
        mkdir -p $HOME/.local/bin
        ln -sf (command -v batcat) $HOME/.local/bin/bat
    end
else if command -q bat
    alias cat="bat --paging=never"
end

# Modern Find Replacement
if command -q fd
    alias find="fd"
end

# ==================================================
# PROMPT & TOOLS INTEGRATIONS
# ==================================================
# Zoxide (Smarter 'cd')
if command -q zoxide
    zoxide init fish | source
end

# Starship Prompt
if command -q starship
    starship init fish | source
end

# ==================================================
# NODE VERSION MANAGEMENT (nvm.fish)
# ==================================================
# Fish-native, no bash shim needed. Installed via Fisher (see top of file).
# It manages its own PATH/version switching automatically — nothing to
# source or configure here.