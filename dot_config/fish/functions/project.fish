function project --description "Lay out the current Rex session for a project: nvim, lazygit, opencode + shell"
    if not set -q REX_BLOCK[1]; or test -z "$REX_BLOCK"
        echo "project: run this inside Rex" >&2
        return 1
    end

    for tool in rex jq lazygit opencode nvim
        if not command -sq $tool
            echo "project: $tool not found in PATH" >&2
            return 1
        end
    end

    # No argument: the current folder. Otherwise a path, or a zoxide query.
    set -l dir $PWD
    if set -q argv[1]
        if not set -q argv[2]; and test -d "$argv[1]"
            set dir (path resolve -- "$argv[1]")
            or return 1
        else
            if not command -sq zoxide
                echo "project: zoxide is required to search for a directory" >&2
                return 1
            end
            if not set dir (zoxide query -- $argv)
                echo "project: could not resolve '$argv'" >&2
                return 1
            end
        end
    end
    if test (count $dir) -ne 1; or not test -d "$dir"; or not test -x "$dir"
        echo "project: directory unavailable: $dir" >&2
        return 1
    end

    # Tabs 2 and 3 open in the background, so this tab keeps focus and becomes nvim.
    if not rex window new -c "$dir" --focus=false -- lazygit >/dev/null
        echo "project: could not open the LazyGit tab" >&2
        return 1
    end
    set -l window (rex window new -c "$dir" --focus=false --json -- opencode)
    or begin
        echo "project: could not open the OpenCode tab" >&2
        return 1
    end
    set -l block (printf '%s\n' $window | jq -er '.block_ids[0] | strings | select(length > 0 and (test("[[:space:]]") | not))')
    if test $status -ne 0; or test (count $block) -ne 1
        echo "project: Rex returned no usable OpenCode pane ID" >&2
        return 1
    end
    if not rex split -b "$block" --split=right --ratio 25 -c "$dir" --focus=false >/dev/null
        echo "project: could not split the OpenCode tab" >&2
        return 1
    end

    builtin cd -- "$dir"; or return 1
    nvim
end
