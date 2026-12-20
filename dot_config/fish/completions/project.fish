complete -c project -f
complete -c project -n '__fish_is_nth_token 2' -a "(__fish_complete_directories (commandline -ct))"
