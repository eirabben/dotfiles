function spf --description "Open superfile; quitting with Q cds into its directory"
    set -l lastdir "$HOME/Library/Application Support/superfile/lastdir"
    command spf $argv
    if test -f $lastdir
        source $lastdir
        command rm -f -- $lastdir
    end
end
