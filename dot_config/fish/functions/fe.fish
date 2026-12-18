function fe --description "Find files and open them in the editor"
    set -l files (
        fd --type f --hidden --exclude .git --print0 |
        fzf --read0 --print0 --multi \
            --preview 'bat --color=always --style=numbers -- {}' |
        string split0
    )

    if set -q files[1]
        $EDITOR -- $files
    end
end
