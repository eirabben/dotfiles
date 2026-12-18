# Git
abbr -a g git
abbr -a gs git status
abbr -a ga git add
abbr -a gaa git add --all
abbr -a gc git commit
abbr -a gcm --set-cursor 'git commit -m "%"'
abbr -a gca git commit --amend
abbr -a gp git push
abbr -a gpf git push --force-with-lease
abbr -a gl git pull
abbr -a gf git fetch
abbr -a gd git diff
abbr -a gds git diff --staged
abbr -a gsw git switch
abbr -a gswc git switch -c
abbr -a gco git checkout
abbr -a glog git log --oneline --graph --decorate -20
abbr -a gst git stash
abbr -a gstp git stash pop

# DDEV
abbr -a dds ddev start
abbr -a ddx ddev stop
abbr -a ddr ddev restart
abbr -a ddl ddev launch
abbr -a ddsh ddev ssh
abbr -a ddc ddev craft
abbr -a ddci ddev composer install
abbr -a ddcu ddev craft up
abbr -a ddciu 'ddev composer install && ddev craft up'
abbr -a ddcq ddev craft queue/listen --verbose
abbr -a ddn ddev npm
abbr -a ddyd ddev yarn run dev
abbr -a ddim ddev import-db --file=
abbr -a ddex ddev export-db --file=

# devbox
abbr -a dbx devbox
abbr -a dpc devbox php craft
abbr -a dbc devbox composer
abbr -a dbn devbox npm
abbr -a dbp devbox pnpm

# Docker
abbr -a dc docker compose
abbr -a dcu docker compose up -d
abbr -a dcd docker compose down
abbr -a dcl docker compose logs -f
abbr -a dps docker ps

# Homebrew
abbr -a bi brew install
abbr -a bs brew search
abbr -a bu 'brew update && brew upgrade'
abbr -a up topgrade

# chezmoi
abbr -a cz chezmoi
abbr -a czd chezmoi diff
abbr -a cza chezmoi apply
abbr -a cze chezmoi edit
