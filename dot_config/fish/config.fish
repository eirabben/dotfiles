if status is-interactive
    fish_config theme choose "Catppuccin Macchiato" --color-theme=dark
    starship init fish | source
    # Replaces `cd` with zoxide (`cdi` for the interactive picker).
    zoxide init fish --cmd cd | source
    fzf --fish | source
    # Loaded after fzf so atuin owns Ctrl-R (history); fzf keeps Ctrl-T / Alt-C.
    atuin init fish --disable-up-arrow | source
end
