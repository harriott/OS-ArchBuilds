#!/bin/bash

# bash $OSAB/bs-2-into_dscp/5-softwares.sh

if [[ ! $TERM =~ tmux ]]; then echo "Run this from tmux!"; exit; fi

set -v  # prints each statement here, including comments
# prs  defined in  $AjB/bashrc-console
shopt -s expand_aliases; source $AjB/alias_pikaur  # pikn, prs

# #=> $TERM
# pikn alacritty  # Alacritty
# pikn kitty
# pikn tmux-fingers
# pikn xterm

# #=> audio
# pikn espeak-ng
# pikn spectroterm
# pikn pwvucontrol  # takes ages, for  PulseAudio  volume icon

# #==> Cmus
# [ -d ~/.config/cmus ] || mkdir ~/.config/cmus
# pikn cmus
# # pikn cmus-git

# #==> MPD
# pikn mpd
# [ -d ~/.mpd/playlists ] || mkdir -p ~/.mpd/playlists
# [ -d ~/music ] || mkdir -p ~/music

# #==> MPD - vimpc-git
# pikn vimpc-git

# #=> code-minimap-bin
# # /usr/share/bash-completion/completions/code-minimap.bash  for  minimap.vim
# pikn code-minimap-bin

# #=> documenting
# pikn dict-moby-thesaurus
# pikn dictd
# pikn vale  # Vale prose linting from cli, also for  ALE

# #==> human language
# pikn aspell-en aspell-fr
# pikn hunspell-en_gb
# pikn grammalecte
# pikn nuspell

# #=> file contents
# pikn ansifilter
# pikn dos2unix
# pikn joe
# pikn sd  # chmln.sd
# pikn tspreed  # words of a text at preferred speed

# #=> file contents - bat
# # bat-modules, batdiff, batgrep, batman, batpipe, batwatch, prettybat
# pikn bat-extras  # brings in bat (used in  fzf --preview)
# pikn entr  # (also used by batwatch)
# pikn prettier  # (needs  nodejs)
# pikn python-black
# pikn shfmt

# #=> file manage
# pikn fzy
# pikn gitleaks
# pikn rsnapshot
# pikn superfile

# #==> CliFM 0 noto-fonts-emoji
# pikn noto-fonts-emoji  # don't work in  urxvt  or  xterm...

# #==> CliFM 1 clifm-git
# pikn clifm-git  # $AjB/bashrc-console

# #=> help
# pikn cheat-bin
# pikn pinfo-git

# #=> hw
# pikn diskonaut
# pikn exfatprogs  # exFAT utilities
# pikn hwinfo

# #=> hw - HPEB840G3x
# pikn intel-hybrid-codec-driver-git
# pikn nbfc-linux  # fan control for  HPEB840G3x

# #=> LanguageTool
# pikn languagetool  # for the GUI
# pikn textidote-bin

# #=> Neovim
# pikn neovim

# #=> network
# pikn aria2
# pikn bandwhich
# pikn bind-tools  # DNS Lookup utility
# pikn chromium  # Chromium
# pikn msmtp-mta  # brings in  msmtp
# pikn mtr  # network diagnostic tool
# pikn rtorrent
# pikn transmission-cli

# #=> network - OpenSSH
# pikn openssh; g="$HOME/sshd_config"; sudo cp /etc/ssh/sshd_config $g; chown jo:jo $g

# #=> npm 0 configure npm-global
# [ -d ~/.npm-global ] ||  mkdir ~/.npm-global
# npm config set prefix=$HOME/.npm-global

# #=> npm 1 packages
# npm i -g carbonyl
# npm i -g cowsay
# npm i -g cspell
# npm i -g htmlhint
# npm i -g js-beautify
# npm i -g mapscii  # world map in terminal
# npm i -g wikit  # open Wikipedia page in browser from terminal

# #=> packages
# pikn downgrade  # Arch packages

# #==> devtools
# # mkdir /mnt/SD480GSSDPlus/chroot
# pikn devtools  # for package managers
# pikn rebuild-detector  # for packages that might need rebuilding

# #=> Perl modules
# pikn perl-clone-pp  # for  perl-data-printer
# pikn perl-data-printer  # provides  Data::Printer

# #=> Python - projects
# pikn python-virtualenvwrapper

# #==> uv
# pikn uv

# #===> modules
# uv tool install gdown
# uv tool install proselint
# uv tool install radio-active
# uv tool install terminal-colors
# uv tool install yaml2toml

# #=> Rust 0 update
# rustup update

#=> Rust 1 crates
cargo install didyoumean  # dym
# cargo install pipecolor  # dalance/pipecolor
# pikn cargo-cache
# pikn cloudflare-speed-cli
# pikn didyoumean  # provides  dym
pikn dust
pikn gitui
pikn igrep
pikn typos  # for correcting mistakes in source code

#=> security - PGP
pikn pgpdump  # OpenPGP packet visualizer
pikn sequoia-sq

#=> security - python-fangfrisch 0 install
pikn python-fangfrisch  # further databases/signatures for  ClamAV

#=> security - python-fangfrisch 1 configure
# 1 create database structure
sudo -u clamav /usr/bin/fangfrisch --conf /etc/fangfrisch/fangfrisch.conf initdb

# 2 enable systemd timer
sudo systemctl enable fangfrisch.timer --now

#=> shell
pikn cmatrix
pikn figlet-fonts  # brings in figlet
pikn figurine
pikn fortune-mod
pikn grc  # garabik/grc - colourised output in terminal
pikn julia-bin  # for displaying sixels
pikn libsixel  # for  sixel  graphics
pikn lolcat++
pikn lsix-git  # for sixels
pikn moreutils
pikn shell-color-scripts-git  # DT's  colorscript -r
pikn termdown
pikn tty-clock-git
pikn zellij  # Zellij

#==> ble.sh
pikn atuin
pikn blesh-git

#==> flyline
pikn bash-completion
pikn flyline

#=> system
pikn gtop
pikn lnav  # Logfile Navigator
pikn sysstat  # brings in  lm_sensors
pikn systeroid
pikn sysz  # fzf terminal UI for systemctl

#=> WAN
gpg --keyserver keyserver.ubuntu.com --recv-keys 1C61A2656FB57B7E4DE0F4C1FC918B335044912E  # Dropbox public key
pikn chawan-git
pikn fping
pikn github-copilot-cli-bin
pikn gping
pikn librespeed-cli
pikn neomutt  # brings in  notmuch-runtime
pikn rdrview-git  # extract the main content from a webpage
pikn speedtest-cli
sudo systemctl enable systemd-resolved.service --now

