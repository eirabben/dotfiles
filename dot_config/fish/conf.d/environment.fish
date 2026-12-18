fish_add_path -g /opt/homebrew/bin /opt/homebrew/sbin "$HOME/.composer/vendor/bin" "$HOME/.cargo/bin" "$HOME/.local/bin" /usr/local/bin /usr/local/sbin "$HOME/Code/Repos/devbox"
# Rex CLI ships with the Rex server (fish_add_path skips it if Rex isn't installed).
fish_add_path -g "$HOME/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS"

set -gx EDITOR nvim

# Many tools (e.g. superfile, lazygit) default to ~/Library/Application Support
# on macOS unless XDG_CONFIG_HOME is set. Point them at the chezmoi-managed ~/.config.
set -gx XDG_CONFIG_HOME "$HOME/.config"

# Match the Catppuccin Macchiato theme used everywhere else.
set -gx BAT_THEME "Catppuccin Macchiato"

# Load lazygit's config merged with the Catppuccin theme.
set -gx LG_CONFIG_FILE "$HOME/.config/lazygit/config.yml,$HOME/.config/lazygit/theme.yml"

# eza also defaults to ~/Library/Application Support on macOS (theme.yml lives here).
set -gx EZA_CONFIG_DIR "$HOME/.config/eza"

# Catppuccin Macchiato for fzf.
set -gx FZF_DEFAULT_OPTS "\
--color=bg+:#363a4f,bg:#24273a,spinner:#f4dbd6,hl:#ed8796 \
--color=fg:#cad3f5,header:#ed8796,info:#c6a0f6,pointer:#f4dbd6 \
--color=marker:#b7bdf8,fg+:#cad3f5,prompt:#c6a0f6,hl+:#ed8796 \
--color=selected-bg:#494d64,border:#6e738d,label:#cad3f5"
