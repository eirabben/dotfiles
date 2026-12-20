function project --description "Launch nvim, lazygit and opencode in the current or a new Rex session"
    if set -q argv[3]
        echo 'Usage: project [name [directory]]' >&2
        return 2
    end
    if set -q argv[1]; and string match -rq '^(-|\s*$)' -- "$argv[1]"
        echo 'project: provide a nonblank name without a leading dash' >&2
        return 2
    end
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

    set -l dir $PWD
    set -l target
    set -l session
    if set -q argv[2]
        if not test -d "$argv[2]"; or not test -x "$argv[2]"
            echo "project: directory unavailable: $argv[2]" >&2
            return 1
        end
        set dir (path resolve -- "$argv[2]")
        or return 1
        set -l created (rex new "$argv[1]" -c "$dir" --json -- nvim)
        or return 1
        set session (printf '%s\n' $created | jq -er '.session_id | strings | select(length > 0 and (test("[[:space:]]") | not))')
        if test $status -ne 0; or test (count $session) -ne 1
            echo 'project: Rex returned no usable session ID' >&2
            return 1
        end
        # Rex otherwise targets the session containing this shell.
        set target -s "$session"
    else if set -q argv[1]
        rex session rename -- "$argv[1]"; or return 1
    end

    # Tabs 2 and 3 open in the background, so this tab keeps focus and becomes nvim.
    if not rex window new $target -c "$dir" --focus=false -- lazygit >/dev/null
        echo "project: could not open the LazyGit tab" >&2
        return 1
    end
    set -l window (rex window new $target -c "$dir" --focus=false --json -- opencode)
    or begin
        echo "project: could not open the OpenCode tab" >&2
        return 1
    end
    set -l block (printf '%s\n' $window | jq -er '.block_ids[0] | strings | select(length > 0 and (test("[[:space:]]") | not))')
    if test $status -ne 0; or test (count $block) -ne 1
        echo "project: Rex returned no usable OpenCode pane ID" >&2
        return 1
    end
    if not rex split $target -b "$block" --split=right --ratio 25 -c "$dir" --focus=false >/dev/null
        echo "project: could not split the OpenCode tab" >&2
        return 1
    end

    if set -q argv[2]
        rex do session.select session_id="$session"; or begin
            echo "project: created '$argv[1]' but couldn't switch to it. Select it in Rex." >&2
            return 1
        end
    else
        nvim
    end
end
