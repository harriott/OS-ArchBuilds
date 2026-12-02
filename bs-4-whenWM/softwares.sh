#!/bin/bash

# softwares that require a WM

# bash $OSAB/bs-4-whenWM/softwares.sh

if [[ ! $TERM =~ tmux ]]; then echo "Run this from tmux!"; exit; fi
shopt -s expand_aliases; source $AjB/buildy  # pikn, prs, rpdhE
read -p 'Have you run  piku? '
set -v  # prints each statement here, including comments

# #=> $TERM - WezTerm
# # pikn wezterm
# pikn wezterm-git  # takes a long, long time

# #=> audio
# pikn blanket  # Blanket
# pikn mousai  # similar to Shazam
# pikn mpdris2  # for MPD
# pikn quodlibet  # Quod Libet
# pikn simple-wireplumber-gui
# pikn sox
# pikn ymuse  # for MPD, takes ages to compile

# #==> mpv
# pikn mpv
# s="$HOME/.config/mpv/scripts"; [ -d $s ] || mkdir -p $s

# #=> AV
# pikn obs-studio  # OBS Studio
# pikn playerctl  # $OSL/QR/QR.md
# pikn vlc vlc-gui-ncurses vlc-plugin-ffmpeg

# #==> OpenShot
# # pikn libopenshot libopenshot-audio libopenshot-audio-docs openshot
# # prs libopenshot-audio libopenshot-audio-docs
# pikn libopenshot-git libopenshot-audio-git libopenshot-audio-docs openshot-git

# #=> coding
# pikn gopls  # Go language server
# pikn jq
# pikn tree-sitter-cli
# pikn yamllint
# pikn yj-git  # convert between HCL, JSON, TOML, YAML

# #==> Perl module File::Slurp
# pikn perl-file-slurp  # $misc/CP/workHours/makeDats.pl

# #==> Perl module JSON
# pikn perl-json  # $misc/CP/PerlTools/FM-json-md.pl

# #==> Perl module Regexp::Common
# pikn perl-regexp-common  # $CPenc/dpl/Perl/numbers_or_not.pl

# #==> Perl modules JSON::Parse, JSON::Tokenize, JSON::Whitespace
# pikn perl-json-parse  # $misc/CP/PerlTools/FM-json-md.pl

# #=> documenting
# pikn odt2txt
# pikn zim-tools  # Kiwix

# #==> LibreOffice Fresh install
# # pikn libreoffice-fresh-en-gb
# pikn libreoffice-fresh-fr
# libreoffice &
# read -p '- first-run of LibreOffice - close it'

# #==> markdown
# pikn apostrophe  # Apostrophe markdown editor
# pikn glow

# #==> PDF - qpdfview
# gpg --recv-keys 1F521FF0F87E9E1CDE46B8A9F4928C4DD24D4DF8  # Adam Reichold's public key
#     pikn qpdfview

# #==> PDF - Zathura 0 tessdata
# pikn tesseract-data-eng

# #==> PDF - Zathura 1 zathura-pdf-mupdf
# pikn zathura-pdf-mupdf
# z="$HOME/.config/zathura"; [ -d $z ] || mkdir $z
# # zathurarc  symlinked in  $ABno-set/jo-3-whenWM.sh

# #==> TeX Live - perl-tk
# pikn perl-tk  # needed for  tlmgr -gui

# #=> file manage
# pikn dragon-drop  # for nnn
# pikn fdupes
# pikn ithub-cli  # GitHub CLI
# pikn mcat-bin
# pikn peazip
# pikn vimiv  # Vimiv

# #=> hw
# pikn asunder  # graphical Audio CD ripper, takes ages
# pikn cpu-x

# #==> cameras
# pikn cameractrls
# pikn guvcview  # (GTK+ UVC Viewer) webcam application (V4L2 camera devices)

# #==> for paper
# pikn brother-mfc-j5340dw
# # pikn epson-inkjet-printer-escpr2  # Epson Expression XP-2150
# # pikn iscan  # epkowa SANE backend
# pikn sane  # SANE

# #===> hplip
# pikn hplip
# pikn python-pyqt5

# #====> hplip-plugin 0 HPLIP key
# gpg --keyserver hkps://keyserver.ubuntu.com --recv-keys 82FFA7C6AA7411D934BDE173AC69536A2CF3A243
# # - see  ~/Arch/AUR/hplip-plugin/PKGBUILD
# rpdhE

# #====> hplip-plugin 1 install
# pikn hplip-plugin

# #=> imagey
# pikn feh
# pikn ffmpegthumbnailer  # for  /usr/share/clifm/plugins/vid_viewer.sh
# pikn gifski  # (for making animated GIFs)
# pikn gimp  # GIMP
# pikn gnuplot
# pikn graphicsmagick  # GraphicsMagick
# pikn img2pdf
# pikn librecad  # LibreCAD
# pikn mermaid-cli  # flowcharts
# pikn nsxiv
# pikn oculante
# pikn peek  # (GIF Screen Recorder)
# pikn pqiv
# pikn resvg  # for SVG's in Yazi in WezTerm
# pikn sxiv
# pikn xnviewmp  # XnView MP
# pikn zbar  # ZBar

# #==> nomacs
# pikn nomacs
# nomacs &
# read -p 'Ctr+Shift+p > English > Close  then  Close on ESC'

# #==> Perl module Image::ExifTool
# pikn perl-image-exiftool  # $onGH/jpgorhor/jpgorhor.pl

# #=> Java
# pikn java-commons-lang  # (for pdftk's functions)
# pikn java-environment-common  # for  JDK
# pikn java-runtime-common  # supposedly for  JRE, but anyway provides  /usr/bin/java
# pikn pdftk

# #=> Rust 0 rustup
# rustup update
# rpdhE

# #=> Rust 1 crates
# pikn clang; cargo install --git https://github.com/itsjunetime/tdf.git  # takes ages
# pikn qrtool  # for QR code

# #=> serve
# pikn hugo  # Hugo

# #==> php
# pikn php
# sudo sed -i 's#^;date.timezone =#date.timezone = Europe/Paris#' /etc/php/php.ini

# #==> php-fpm
# pikn php-fpm
# sudo systemctl enable php-fpm.service --now
# sudo usermod -aG http jo

# #=> softwares
# pikn asciinema
# pikn asciinema-agg  # takes ages
# pikn flatpak xdg-desktop-portal-xapp
# pikn gucharmap
# pikn pacfinder
# pikn pscircle
# pikn qalculate-gtk
# pikn sqlitebrowser

# #==> enable multilib
# sudo sed -i 's/#\[multilib]/[multilib]/' /etc/pacman.conf
# sudo sed -i '/^\[m/{n;s/#I/I/}' /etc/pacman.conf
# rpdhE

# #=> text wrangling
# pikn featherpad  # FeatherPad

# #==> Vim 0
# pikn neovide python-flake8 python-pynvim

# #==> Vim 1 ShellCheck
# # (after  pandoc, for bash linting in xVim)
# pikn shellcheck  # brings in Haskell

#=> WAN
pikn falkon firefox
pikn fastmail
pikn kiwix-desktop
pikn signal-desktop  # Signal
pikn google-chrome  # Google Chrome
pikn zen-browser  # Zen Browser, takes ages...
pikn zoom

#==> Dropbox 0 install
# (once  Dropbox public key)
pikn dropbox

#==> Dropbox 1 prevent automatic updates
# allowing Arch installation to work
install -dm0 ~/.dropbox-dist  # s ~/.dropbox-dist

#==> Rclone
pikn rclone
r="$HOME/.config/rclone"; [ -d $r ] || mkdir $r

#==> Thunderbird 0 install
pikn thunderbird-i18n-en-gb
thunderbird &
read -p '- first-run of  Thunderbird  to generate a dummy  Profile, not to be hereafter used'

# #==> Thunderbird 1 remove
# prs thunderbird thunderbird-i18n-en-gb

