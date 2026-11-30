vim: nospell:

    $OSAB/QR/QR.md; m4ps 0 1
    r $misc/linux/QR  # for my more general linux QuickReference

my Arch QuickReference, some of which is relevant to my WSL Ubuntu builds

    /usr/share/doc/arch-wiki/html/en/
    [[ $host =~ HPEB840G3(7|8) ]] && o hi
    bm  # (in a wide enough terminal) fuzzy search for manuals
    ch /usr/share/doc/arch-wiki/html/en
    gsimplecal &  # toggle the little month pop-up
    i bc
    i datediff
    r $TeNo/TN
    spd-say hi
    tty-clock -bcs
    ~/.config/pnmixer/config

- POSIX - JOBS(1P)
- Trusted Users

# audio
    $ABjo/music/music_rotate.sh
    pactl set-sink-volume @DEFAULT_SINK@ 75%
    spectroterm -acp --green 17 --orange 17 --red 17
    spectroterm -acp --green 235 --orange 235 --red 235
    spectroterm -acp --pipewire-fix --green 17 --orange 17 --red 17
    sudo fuser --all --verbose /dev/snd/*

pulseaudio(1)

## cmus
    $ABjo/wm/cmus-rc.conf
    :Man cmus
    :Man cmus-remote
    pgrep cmus

### kill
    kill -9 "$(pidof cmus)"

#### manually
get the PIDs `ps ax | grep cmus` then for each `kill -9 PID`

### queue
    $ABjo/wm/cmusqueue.sh
    $Drpbx/music/toSort/cmusq

## Kew
    $ABjo/kewrc
    kew
    kew play $Drpbx/music

## libpulse
    pactl -h
    pactl info
    pactl list short
    pactl list sinks | grep -B1 -A9 State:

(also brought in by `pipewire-pulse`)

## MPD
    $ABjo/music/MPD/mpd.conf

### mpd.service
    systemctl --user enable mpd.service --now
    systemctl --user disable mpd.service --now
    systemctl status mpd

### vimpc
    i vimpc
    pgrep vimpc

- `$ABjo/music/MPD/vimpcrc` maps a better `q` among other things
- `vp` (`$AjB/bashrc-wm`)

### ymuse
- run `vimpc` to refresh the tracks
- Xfce Panel (`$OSAB/mb-sbMb/build.txt`)

## Quod Libet
    pkill quodlibet

### Ex Falso
    pkill exfalso

follows my `PCManFM` folder settings

## SoX
    i sox

### rec
    rec -c 2 sox.flac  # record in stereo
    rec -h

symlinked to `rec_ng`

# Bash
    $ABno/Bash/jazz/bashrc
    $ABno/root/bashrc
    $AjB/bash_history.sh
    $AjB/bash_profile
    /etc/profile
    cgabck () { ... compgen ...} # aliases builtins commands keywords
    EscEsc  # toggle sudo
    i jobs
    o $BASH_LOADABLES_PATH
    tput bel  # bell

BASH(1)

## ble.sh
    $ABno/Bash/ble-atuin
    ble-bind -P | fzf
    r /usr/share/blesh/

- ` ` expands
- `Ctrl-xCtrl-v` = `display-shell-version` colourful
- `F1` = `vi_xmap/command-help`
- replaces `GNU Readline`
- Stopped jobs might need `kill -9 %n` (`n` being the job number) twice...

### Atuin
`$ABno/Bash/ble-atuin` sets `Ctrl+u` for colourful & informative history

#### history.db
    sqlite3 ~/.local/share/atuin/history.db .dump > $machLg/jo/shell/Atuin-history_dump.sql
        $coAr/ml-sbMb/jo/Bash_settings/Atuin-history_dump.sql

## completion
    complete 2>&1 | tee $machLg/jo/Bash_settings/bash.cmplt
    r /usr/share/bash-completion

## help
    :Man bash
    pinfo bash
    pinfo -m bash

## pager - less
    less <file>

### commands
    h -> help
    j,k -> down/up

## pager - moor
    mo -h

`mo` aliased in `$ABno/Bash/bashrc-generic`

## time
    $OSAB/bs-5-when_myDrA/rsnapshot.sh
    im time

## directory structures
    <directory>  # cd <directory>  ( shopt autocd )
    file ~/.vim  # shows symlink source
    namei ~/.vim  # shows tree, including symlink sources

# coreutils
    :Man mktemp

- CAT(1)
- CP(1)
- CUT(1)
- DATE(1)
- INSTALL(1)
- MV(1)
- SORT(1)
- STAT(1)
- TAIL(1)
- UNIQ(1)
- WC(1)
- YES(1)

## env
    env | fzf
    grc env

ENV(1)

## ls
    dircolors --print-ls-colors
    ls ~/{go,mus*,*Shot}; o

LS(1)

### man
    :Man ls
    im ls

# documenting
    r $Sig

## dict
    $AjB/bashrc-console
    :Man dict
    i dict

- client for the Dictionary Server Protocol - nothing stored locally
- finding answers online

## Kiwix - OpenZIM
    zimcheck <file.zim>
    zimdump info <file.zim>
    zimdump show <file.zim>

`zimdump dump --dir=dump <file.zim>` dumps contents to new directory `dump`

## LibreOffice
    bash $OSAB/bs-4-whenWM/5-LibreOfficeConfig.sh

`lowriter &` = `libreoffice --writer &`

### Calc
- `:Man localc` is basic
- `localc french.csv &` then `Character set > Unicode (UTF-8)`

## PDF
    i pdfinfo
    pdfjam

### Ghostscript
    gspdfpng  # Ghostscript convert pdf to png
    gswin64c -h  # version and available devices

### Zathura
    $ABjo/wm/zathurarc  # set window-height <pixels>
    i zathurarc
    zathura -P <page> <pdf> &

## TeX - copied resources
    r $ITref/CP/documenting/TeX
    za $ITref/CP/documenting/TeX/albatross-manual.pdf
    za $ITref/CP/documenting/TeX/blindtext.pdf
    za $ITref/CP/documenting/TeX/LaTeX/etoolbox.pdf
    za $ITref/CP/documenting/TeX/LaTeX/appearance/colour/xcolor.pdf
    za $ITref/CP/documenting/TeX/LaTeX/appearance/datetime2.pdf
    za $ITref/CP/documenting/TeX/LaTeX/appearance/drawing/PGF-TikZ/pgfmanual.pdf
    za $ITref/CP/documenting/TeX/LaTeX/appearance/drawing/PGF-TikZ/pgfplots.pdf
    za $ITref/CP/documenting/TeX/LaTeX/appearance/drawing/PGF-TikZ/worldflags.pdf
    za $ITref/CP/documenting/TeX/LaTeX/appearance/font/psnfss2e.pdf  # includes package pifont
    za $ITref/CP/documenting/TeX/LaTeX/appearance/font/XeLaTeX/fontspec.pdf
    za $ITref/CP/documenting/TeX/LaTeX/appearance/ragged2e.pdf
    za $ITref/CP/documenting/TeX/LaTeX/appearance/symbols/symbols-a4.pdf
    za $ITref/CP/documenting/TeX/LaTeX/appearance/url.pdf
    za $ITref/CP/documenting/TeX/LaTeX/LaTeX3/tabularray.pdf
    za $ITref/CP/documenting/TeX/LaTeX/structure/classes/memoir/memman.pdf
    za $ITref/CP/documenting/TeX/LaTeX/structure/CV/Currvita/currvita.pdf
    za $ITref/CP/documenting/TeX/LaTeX/structure/multicol.pdf
    za $ITref/CP/documenting/TeX/LaTeX/structure/parts/hyperref/hyperref-doc.pdf
    za $ITref/CP/documenting/TeX/LaTeX/structure/parts/labelling/fancyref.pdf
    za $ITref/CP/documenting/TeX/LaTeX/structure/parts/lists/easylist-doc.pdf
    za $ITref/CP/documenting/TeX/LaTeX/structure/parts/lists/enumitem.pdf
    za $ITref/CP/documenting/TeX/LaTeX/structure/parts/titling/contrib-titlesec/titlesec.pdf
    za $ITref/CP/documenting/TeX/LaTeX/structure/parts/scalerel.pdf
    za $ITref/CP/documenting/TeX/LaTeX/structure/pdfpages.pdf

## TeX - LaTeX
    r $GRs/CP/MartinThoma-LaTeX-examples
    r $ITmCP/TeX/LaTeX  # my MWEs
    x <LaTeX_file_basename>

`mmsc`, `pif`, `xc` defined in `$AjB/bashrc-wm`

### fontspec
    \setmonofont{Caskaydia Cove Regular Nerd Font Complete Mono}
    \setmonofont{Ubuntu Mono}

### LaTeX Polyglossia
    \setmainfont{ArchitectsDaughter}
    \setmainfont{Arimo}
    \setmainfont{FingerPaint-Regular}

## TeX - my packages
    r $LTXj
    r $ITmCP/TeX/LaTeX
    r ~/texmf

## TeX Live
    /usr/local/texlive/2025/texmf-dist/doc/info
    locx .fmt
    pdfjam
    Q texlive > $machLg/TeXLive/Arch_packages-$(date '+%Y%m%d%H%M').txt

### Arch package files
    C /usr/share/texmf-dist/tex/latex/
    /usr/share/texmf-dist/tex/latex/memoir/memoir.cls

### native install
    /usr/local/texlive/2025/texmf-dist/doc/latex/comprehensive/README
    /usr/local/texlive/2025/texmf-dist/doc/latex/comprehensive/SYMLIST
    /usr/local/texlive/2025/texmf-dist/doc/latex/comprehensive/source/symbols.tex
    /usr/local/texlive/2025/texmf-dist/doc/
    /usr/local/texlive/2025/texmf-dist/tex/latex/base/nfssfont.tex
    za /usr/local/texlive/2025/texmf-dist/doc/latex/comprehensive/rawtables-a4.pdf
    za /usr/local/texlive/2025/texmf-dist/doc/latex/comprehensive/symbols-a4.pdf
    za /usr/local/texlive/2025/texmf-dist/doc/latex/memoir/memman.pdf
    za /usr/local/texlive/2025/texmf-dist/doc/man/man1/psutils.man1.pdf

#### package manager
    /usr/local/texlive/2025/texmf-var/web2c/tlmgr.log
    /usr/local/texlive/2025/texmf-var/web2c/tlmgr-commands.log
    tlmgr info pgfplots
    tlmgr conf > $machLg/TeXLive/tlmgr/conf-$(date '+%y%m%d%H%M').txt
    tlmgr info > $machLg/TeXLive/tlmgr/info-$(date '+%y%m%d%H%M').txt

##### update as su
    tlmgr update --all
    tlmgr update --self

#### size
    13 GiB
    du -h --max-depth=0 /usr/local/texlive
    gdu -nps /usr/local/texlive

#### tcolorbox
    /usr/local/texlive/2025/texmf-dist/doc/latex/tcolorbox/README.md
    /usr/local/texlive/2025/texmf-dist/doc/latex/tcolorbox/tcolorbox-example-poster.tex

# Emacs
    im emacs
    za /usr/share/emacs/31.1/etc/refcards/refcard.pdf
    za /usr/share/emacs/31.1/etc/refcards/survival.pdf
    ~/.emacs.d/.cache

- `T`, `lT` defined in `$AjB/bashrc-terminal`
- `G` defined in `$AjB/bashrc-wm`

## resources
    fd -e org -p $GRs
    r $GRs/d-CP/d-emacs/r-syl20bnr-spacemacs  # local fresh clone
    r $ITref/CP/encoding/Emacs  # PDF guides

### Worg
    $GRs/emacs/_bzg-worg/orgcard.org
    r $GRs/emacs/_bzg-worg

## Spacemacs
    $ITAb/Emacs/sm/.spacemacs
    n ~/.sm/.emacs.d
    nvim -O ~/.sm/.spacemacs ~/.sm/.emacs.d/core/templates/.spacemacs.template -c 'windo difft'

# fcron
    systemctl status fcron.service  # showing recent events

## fcrontab
    VISUAL=vim fcrontab -e  # then make your changes

### spool directory
    /var/spool/fcron

#### check the crontabs therein
    systab.orig  # contains bootrun tabs to catch
    sudo cat /var/spool/fcron/jo.orig

# file contents
    fd -tf -e md -x du -h | sort -hr  # sorted by size
    joe -h | mo
    skl

- CSPLIT(1) = context split
- SPLIT(1)

## awk
    $IrUl/awk
    i gawk

- `-F fs`, (`--field-separator fs`) redefines `FS`
- GAWK(1)

## grep
    grep -E '<someText>|<otherText>'
    grep -r --include "*.sh" ' -f ' .
    grep -ri --exclude-dir *Copied* --include "*.tex" chapterstyle .
    grep -ri --include "*.conf" '#=> ' .
    man grep | grep egrep | xcol egrep fgrep

### manual
- GNU Grep Manual
- GREP(1)

## head
    :Man head

HEAD(1)

## ripgrep
    batgrep
    rg <searchText> -l | xargs sed -i 's/<searchText>/<replaceText>/g'
    rgsm

RG(1)

### man
    :Man rg
    i rg

## sed
    $IrUl/sed
    i sed
    sed -i '/match/{n;Q}' <file>  # remove all lines after match
    tldr sed

SED(1)

### tldr
    tldr -h
    tldr -l  # --list  is vast
    tldr -u  # --update
    tldr tldr

# file manage
    basename ~/Arch/bash_history.sh
    cd $Drpbx; fd -tf -u index.lock -x rm  # in  .git/  folders

- better file managing in `$ABno/Bash/bashrc-generic`
- DIFF(1)
- FILE(1)
- filetype frequencies in `$OSL/nodes/bashrc-console-fm`
- REALPATH(3)
- rsync(1)
- `Thunar` file associations won't work without `~/.local/share/mime/`

## advcpmv
    cpg --help | mo  # man advcp
    mvg --help | mo  # man advmv

## broot
    $ABjo/broot/conf.hjson
    $ABjo/broot/verbs.hjson
    i broot

## CliFM
    C [dir1 [dir2 ...]]
    C $misc
    clifm --open www.archlinux.org  # alternative to  xdg-open
    clifm -h
    clifm -v
    i clifm

### configurations
    $ABjo/CliFM/keybindings.clifm
    kbgen
    r ~/.config/clifm
    ~/.config/clifm/profiles/default/history.clifm
    ~/.config/clifm/.last => workspaces

### commands
    /<glob> -x => recursive search
    ? => basic usage examples
    actions
    alt-. => toggle hidden
    alt-e => $HOME
    alt-h => directory history
    alt-m => mount points
    alt-r => /
    alt-u => up
    bm [a/d] => bookmark [add/delete]
    da => disk_analyzer.sh
    dr => dragondrop.sh
    i => image thumbnails
    ptot <pdf.pdf> => pdftotext
    shift+up => navigate up
    stats
    ws[2] => workspaces

#### configure
    edit / F10 => ~/.config/clifm/profiles/default/clifmrc
    MaxFilenameLen

#### directory/file operations
```
- => fuzzy preview files
// <regex> => fzf rg
d3 => duplicate ELN 3
m 5 3 => move ELN 5 into ELN 3
md <newDirectory>
n <newFile>/<newDirectory/>
t => list trash
u => fails to undelete trash, quit and  tre
vid => ffmpegthumbnailer
```

#### directory navigation
    ++ => fuzzy directory jumper
    b/f => back/forward in directories

#### help
    F1 => manpage
    F2 => manpage > COMMANDS
    F3 => manpage > KEYBOARD SHORTCUTS
    ih => fzf help (esc to quit)

#### ELN's properties
    alt-l => toggles detail view
    p 1 3 => properties of those ELNs

#### quit
    F12
    Q => to current directory

#### refresh screen
    ctrl-r
    rf

#### selection
    c sel => copy selection
    ds 2 4 => deselect those ELNs
    r sel => remove all
    s 2 4 6-9 => select those ELNs
    sb => selection box
    t sel => trash selection

## cp
    :Man cp
    whereis cp

## finding
    find . -iregex '.*\.\(avi\|flv\|mkv\|mov\|mp4\|ogv\)$' > avfiles.txt
    find . -type d -name .git
    find . -type f -name .gitignore
    find . -type f -name "*.pl"
    find . -type f -name "python.vim"

FIND(1)

### configuration files
    fd -I -e conf
    find . -type f -name "*.conf"

### fd
    :Man fd
    fd -e dw -x mv {} {.}.txt  # recursively renames all  *.dw  to  *.txt
    fd . $OSAB | entr notify-send 'a file in $OSAB was modified'
    im fd

### fmtutil.cnf
    cp /etc/texmf/web2c/fmtutil.cnf.pacsave $machLg/etc/texmf-web2c-fmtutil/$(date '+%y%m%d-%H%M').cnf

as root: `find / -xdev -iname "*fmtutil.cnf*"`

### mlocate
    i locate
    im locate

#### regex searches
    locate -r '\.conf$'
    locate -r '\.json$' | mo
    locate -i 'nick cave'

#### updatedb
    $ABnm/etc/updatedb.conf
    doas updatedb
    systemctl status updatedb.timer

### symlinks
    find . -mindepth 1 -maxdepth 1 -type l -ls  # only in this directory

#### recursively
    find . -type l -ls
    find ~ -path '*/.virtualenvs' -prune -o -type l -ls

## listing
    i lsd

### eza
    :Man eza
    e
    e -l -s modified  # time sorted
    e -RL 2  # depth of 2
    e -adl <directory_to_check>  # reports for the directory (not its contents)
    es <path>/*  # red if no symlink reference
    i eza
    more in  $ABno/Bash/bashrc-generic

## nnn
    $coAr/jo/bashrc-console-NNN_BMS
    $ABno-set/plugins_for_nnn.sh
    ~/.config/nnn/sessions
    n [directory]

NNN(1)

## pv
      # pv ARCH_nnnnnn -Yo /dev/sdx

- also works for `RESCUEnnnn`
- nice progress line, but doesn't report bytes
- PV(1)

## ranger
    $OSL/nodes/terminal-ranger/JH.md
    $OSL/nodes/terminal-ranger/scope.sh
    ff $IrUl/cheatsheet.png
    ranger --version

- can't cope with `utf-16le`
- preview snags

### commands
    :delete => (permanently) current file or selection in directory
    :flat 1/0 => 1/0-level directory flattening
    :trash => current file or selection in directory
    ? => start of help dialogue
    ^r => reload
    a => rename_append
    backspace / c-h / zh => toggle hidden
    dd => cut
    du => shell -p du --max-depth=1 -h --apparent-size
    dU => shell -p du --max-depth=1 -h --apparent-size | sort -rh
    E => edit
    f9 => open outside of tmux, for r (allowing images)
    ge => cd /etc
    gh => cd ~
    gM => cd /mnt
    gr => cd /
    gu => cd /usr
    I => rename
    i => inspect file
    or set sort_reverse!
    oz set sort=random
    os chain set sort=size;      set sort_reverse=False
    ob chain set sort=basename;  set sort_reverse=False
    on chain set sort=natural;   set sort_reverse=False
    om chain set sort=mtime;     set sort_reverse=False
    ot chain set sort=type;      set sort_reverse=False
    oe chain set sort=extension; set sort_reverse=False
    oS chain set sort=size;      set sort_reverse=True
    oB chain set sort=basename;  set sort_reverse=True
    oN chain set sort=natural;   set sort_reverse=True
    oM chain set sort=mtime;     set sort_reverse=True
    oT chain set sort=type;      set sort_reverse=True
    oE chain set sort=extension; set sort_reverse=True
    o1 tab_open 1
    o2 tab_open 2
    o3 tab_open 3
    o4 tab_open 4
    o5 tab_open 5
    o6 tab_open 6
    o7 tab_open 7
    o8 tab_open 8
    o9 tab_open 9
    pp => paste
    shift+s => open subshell
    space => mark
    v => mark all
    W => view log
    yy => copy

## rename
    im rename

### perl-rename
    i perl-rename
    perl-rename 's/^\.//' *  # removes leading  .

## rsnapshot
    $ABnm/etc/rsnapshot.conf
    r $rsnapshot
    snapshot_root
    sudo du -sh $rsnapshot
    sm $rsnapshot/aaa.0
    sudo rsync -aAivX --delete --progress $rsnapshot ...

### checking
    ncdu --exclude rsnapshot
    tail -n 44 /var/log/rsnapshot | xcolorize green 'completed successfully' yellow started

#### counts
    find $rsnapshot/.sync/localhost$Drpbx | wc -l
    find $rsnapshot/hourly.0/localhost$Drpbx | wc -l
    sudo find $rsnapshot/hourly.1/localhost | wc -l
    sudo find $rsnapshot/manual.0/localhost | wc -l
    sudo find $rsnapshot/manual.1/localhost | wc -l

#### sizes on sbMb
    cd $rsnapshot/aaa.0/localhost; sudo du -chs boot etc root usr var  # 54G total
    du -hs /mnt/ST4000VN008/rsnapshot/aaa.0/localhost/$Drpbx
    time sudo du -hs /mnt/ST4000VN008/rsnapshot/aaa.0/localhost/home  # took 2m to report 34G

##### $rsnapshot
    df -h /mnt/ST4000VN008
    du -chs /mnt/ST4000VN008/Vs-*

#### when I had it automated
    journalctl -r | grep rsnapshot | grep Consumed | xcol weekly monthly | mo
    journalctl -u rsnapshot@daily -r
    journalctl -u rsnapshot@hourly -r
    systemctl status rsnapshot-hourly.timer

### find
    r $rsnapshot/aaa.0/$host/$DWp
    r $rsnapshot/aaa.1/localhost/$DWp
    r $rsnapshot/aaa.0/$host/home/jo/.recoll
    r $rsnapshot/daily.0/$host/$Drpbx/Photos

#### fRs
    $AjB/bashrc-console
    fRs $AjB bashrc-console
    fRs $DaLi SNCF
    fRs $Drpbx/Cop Björk
    fRs $Drpbx/Cop US 1
    fRs $DWp/pn/internet internet.dw
    fRs $ITccl Ul-Linux-forArch-fonts
    fRs $ITmCP/TeX/LaTeX/tikz shadows-glow.tex
    fRs $LTXj/CzPlanning planning.cls
    fRs $Obc/rc rc.xml
    fRs $onGH/misc/CP/PerlTools mysmsMD.pl
    fRs $TeNo/md-JH-DailyLife DailyLife.md
    fRs $thb profiles.ini
    fRs $vfp/packs-cp/opt/vim-dokuwiki/syntax dokuwiki.vim
    fRs $vfn/lua/lazy dropbar.lua
    fRs $vimfiles/syntax cmusq.vim
    fRs $vfv/plugin plugin.vim
    fRs /etc sudoers

#### my OBS grabs
    find $rsnapshot/*/localhost/home/jo/ -maxdepth 1 -type f -name "*.mkv"
    find $rsnapshot/*/localhost/home/jo/ -maxdepth 1 -type f -name "Queen*.mkv" -exec rm -f {} \;
    find $rsnapshot/*/localhost/home/jo/ -maxdepth 1 -type f -name "2022-*.mkv" -exec rm -f {} \;

#### versions of a particular file
    find $rsnapshot/*/localhost/$TeNo/md-JH-DailyLife/roles/ -maxdepth 1 -type f -name "roles.md" -ls  # not easy to sort
    fd roles.md $rsnapshot/*/localhost/$TeNo/md-JH-DailyLife/roles --max-depth 1 -l | sort > roles.ffl
    $rsnapshot/hourly.0/localhost/$AjB/export-jo

### interval directories
    for y in h d w m; do find $rsnapshot -maxdepth 1 -mindepth 1 -type d -name "$y*" | sort -V; done | while read -r rsd; do o $rsd; done
    sudo diff --no-dereference -qr hourly.0 hourly.1 > hourly0+1.gnudiff

#### permissions
- they're owned by root, but 755 so I can look inside
- the one being backed up to can have permission reduced to 700

### quickly lists all instances of directories
```bash
find $rsnapshot/*ly.*/localhost/mnt/SDU3D1TB/Dropbox/JH/Cafezoide/manage/online/* -type d
for d in $(ls $rsnapshot/hourly.*/localhost/home/jo -dtr); do stat -c '%y %n' $d; done  # hourly instances in time order, but not much use as the dates are original creation
ls *ly.*/localhost/home/jo/.config/copyq -d  # CopyQ data directory instances
ls *ly.*/localhost/mnt/*/S* -d  # finds my Share/Sync2 instances
```

### recent directories
    $rsnapshot/hourly.0/localhost$CzMa/planning/m1-n/n9t-_benevoles-appels-Joseph
    $rsnapshot/hourly.0/localhost$CzMaEx/mine/oab-/noReceipts
    $rsnapshot/hourly.1/localhost$CzMaEx/mine/oab-/noReceipts

### recover folder
    rsync -irtv --delete $rsnapshot/aaa.0/localhost/$maild/ $maild
    sudo rsync -a --info=progress2 $rsnapshot/aaa.0/localhost/home/jo/

### running
    $ABno/rsnapshot/
    doas rsnapshot aaa &
    pgrep rsnapshot
    rsnapshot -t aaa
    sudo pkill rsnapshot

## sizes
    diskus  # size of current directory

### ncdu
    ncdu --exclude Cop-IT

NCDU(1)

## trash-restore "Non parsable trashinfo file..."
    rm -r $Storage/.Trash-1000
    rm -r /mnt/ST4000VN008/.Trash-1000

## tree lists
    $ABno/Bash/bashrc-generic
    :Man tree
    i tree

## Vifm
    FF $ITref/CP/vifm-v0.12-builtin-normal.png
    v  # ($AjB/bashrc-console)
    v $DrJo $DrJo

## zoxide
    ~/.local/share/zoxide/db.zo
    i zoxide
    i zoxide-add
    i zoxide-import
    i zoxide-query
    zq <case_insensitive>  # greps relevant lines from the database  # $AjB/bashrc-console
    zoxide -V
    zoxide query -i <fuzzy_tail_pattern>
    zoxide query -ls | mo

interactive: `zi <fuzzy_tail_pattern> > Enter > <fuzzy_pattern> > Enter/Esc`

# forum
    fbbcode

- Forum Rules
- Topics by ttoirrah https://bbs.archlinux.org/search.php?action=show_user_topics&user_id=88384

# fun
    cat $CPenc/EMOJI_CHEAT_SHEET.gfm
    tint  # tetris

## CMatrix
    cmatrix -u 9 -C blue
    man cmatrix

# fuzzy
    i fzy

## fzf
    FZF_DEFAULT_COMMAND

```bash
f  # with  bat, $ABno/Bash/bashrc-generic
gvim -o `f`  # calling upon fzf
i fzf
```

## skim
    i sk
    i sk
    i sk-tmux

# help
    apropos

## cheat/cheat
    $ABjo/cheat-conf.yml
    ea cheat

`ea` aliased in `$ABno/Bash/bashrc-generic`

## manpages
    o $MANPAGER
    o $MANPATH

## pinfo
    /etc/pinforc
    fd '\.info' /usr
    i fzf
    i pinfo

- lynx-style, but n/N don't work...
- see `$AjB/bashrc-console`

### commands
- no backwards search
- Quite a few don't work, and some crash the terminal...

#### commands that work
    /       -> search
    <space> -> PgDn
    b       -> PgUp
    f       -> next search term

# hw
    :e /run/media/jo
    cd /sys/devices/system/cpu/cpu0/cpufreq
    doas showkey  # keycodes
    r /sys/class/backlight/intel_backlight

## Bluetooth
    blueman-manager &
    sudo rm -r /var/lib/bluetooth  clears out stored devices
    systemctl status bluetooth

## cbh - keyboard
    /usr/include/linux/input-event-codes.h
    setxkbmap -query
    xev | grep keycode

XKEYBOARD-CONFIG(7) > MODELS (= physical arrangement), LAYOUTS (= languages)

### Logitech K280e
      alt+3 --> €
      alt+5 --> ½
       rh | --> ~
       rh \ --> #
    shift+2 --> "
    shift+3 --> £
          " --> @

    :Tabularize /-->/r1c1l0

### xmodmap
    $ABno/m-HPEB840G3x/jo/xmodmap
    xmodmap -pke > $machLg/usr/xmodmap-pke
    xmodmap -pke > $machLg/xmodmap-pke  # $coAr
    XMODMAP(1)

## f1t2t3
    $ABno/m-sbMb/jo/f1t2t3/f1t2t3.sh
    fRs /home/jo/Arch/f1t2t3 f1t2t3.log

## graphics card details
    doas cat /sys/kernel/debug/dri/0/radeon_pm_info
    doas lshw -C display | xcol GeForce NVIDIA Radeon size VGA
    lspci -vnn | grep VGA -A 12 | xcol Intel Radeon size VGA
    lspci -vnnd ::03xx

## lshw
    doas lshw -short
    which lshw

LSHW(1)

## printing
    $AjB/bashrc-wm

### HP ENVY WiFi
    HP ENVY 5532: d0:bf:9c:a2:2f:0e

#### CUPS
    lpoptions -d ENVY_Inspire_7200  # sets as default in  ~/.cups/lpoptions
    lpoptions -p Envy5532 -o PageSize=A4

##### see selected options
    lpoptions -p ENVY_5530 -l | xcol '\*'
    lpoptions -p ENVY_5532 -l | xcol '\*'  # see selected options

#### HPLIP
    hp-levels -p ENVY_5530
    hp-levels -p ENVY_Inspire_7200
    hp-setup -b net 192.168.43.249  # when online
    http://192.168.43.249/

## storage
    $misc/linux/slJH.sh  # check for symlinks which could bother Dropbox
    /proc/filesystems - those supported by the kernel
    doas file -s /dev/sdx(n)
    doas lshw -c disk -short
    for hd in /mnt/* /run/media/jo/*; do o $hd; done
    grc lsblk -f
    i ioping

- `Asunder CD Ripper` rips to `~`
- optical: `growisofs`

### directories - dua-cli
    dua [i]
    dua -h

optimised for SSDs

### directories - gdu
    i gdu
    gdu -d
    gdu -nps <directory>

### hdparm
    doas hdparm -I /dev/sda

HDPARM(8)

### mkfs.ext4
`/etc/mke2fs.conf` has bytes-per-inode ratios for usage types

### non-optical
    df -h | xcol mnt media
    doas file -s /dev/sdxn | xcol bit FAT
    grc df -h /run/media/jo/*

- FINDMNT(8)
- GPT fdisk

#### fsck
- FSCK(8)
- `sudo umount /dev/sdxn` for `sudo fsck -MV /dev/sdxn`

#### Trash
    gio trash --empty  # empties all .Trash-1000
    gio trash --list  # lists trash by locations

##### snags
    rm -r .Trash-1000/info
    sudo rm -r .Trash-1000/files/<something-thats-stuck>  # can take a while...

### udiskie
    $Obc/autostart/autostart
    pgrep udiskie
    pkill udiskie
    udiskie -h

UDISKIE(8)

## suspend
- `/sys/power/mem_sleep` states [current]
- `fn+f12` invokes `XF86Sleep` = `systemctl suspend`

## wipefs
- `-a` (= `--all`) signatures
- WIPEFS(8)

# imagey
```bash
im gs
jpo  # defined in my $AjB/bashrc-wm
rm -r ~/.thumbnails/normal/*
xterm -geometry 160x70+20+20 -ti vt340 -e "lsix; $SHELL" &  # sixel thumbnails
```

## ImageMagick
    magick -list color > $coAr/IM-magick-list_color.txt

font list: `magick -list font > $machLg/IMfonts.IMfo`

## [n]sxiv
```bash
rm -r ~/.cache/sxiv/*
```

### nsxiv
    i nsxiv
    ns  # see $AjB/bashrc-wm

## pqiv
    pq  # pqiv (recursive, no info, sorted, 2s fade - $AjB/bashrc-wm)

pqiv(1)

## scanimage
    S 55n 3 <imagefilename> <scanheight>

see `$Imagey/Scan.sh`

## XnView MP
    xnviewmp . &

Useable backup when `nomacs` not available, but presents some png's with roughly painted orange background...

### landscape print
- to `HP Envy Inspire 7220e`, prints as cropped portrait
- to `PDF` (= `~/jo/print.pdf`)

## ZBar
- `zbarimg <image_containing_a_QR_code>` decodes the QR
- ZBARIMG(1)

# multimedia
    /usr/lib/vlc/plugins
    ~/.config/obs-studio/logs

```bash
for t in *.mp3; do aet "$t" 3; done
mediainfo -h | mo
```

PLAYERCTL(1)

## mpv
    $misc/CP/mpv.conf
    :Man mpv
    r /usr/share/doc/mpv
    rgsm mpv -l $ITAb/ml-$host/pm/cu

MPV(1)

## OBS Studio Settings
    Hotkeys > [ Start Recording  Stop Recording ] > Win+Space (= Super + Space)

sbMb: `Video > [ Output (Scaled) Resolution > 1280x720  Common FPS Values > 30 ]`

## OpenShot
    r ~/.openshot_qt
    ~/.openshot_qt/openshot.settings

won't open if `cmus` is playing a track

### less interesting
    r ~/.cache/openshot
    r ~/.local/share/openshot

# natural languages
    grammalecte-cli -h

## LanguageTool package
```bash
languagetool  # GUI
whereis languagetool
```

## LanguageTool symlinked
```bash
java -jar $ITccl/CP/LanguageTool/languagetool-commandline.jar -h
java -jar $ITccl/CP/LanguageTool/languagetool-commandline.jar --list  # languages
```

### version
```bash
$ITccl/CP/LanguageTool/README.md
java -jar $ITccl/CP/LanguageTool/languagetool-commandline.jar --version
```

# network
    curl ifconfig.co  # IP address
    doas bandwhich
    s="$machLg/network/services"; o 'vim: ft=services:' > $s; echo '' >> $s; cat /etc/services >> $s

## iwctl
    $coAr/build/bs-iwctl/
    :Man iwctl  " minimal

`-P` (= `--passphrase`)

## iptraf-ng
    doas iptraf-ng -d wlan0  # detailed
    doas iptraf-ng -i wlan0  # IP traffic monitor
    doas iptraf-ng -s wlan0  # TCP/UDP traffic
    doas iptraf-ng -l wlan0  # LAN stations
    doas iptraf-ng -z wlan0  # packet counts

`doas iptraf-ng > Configure...` isn't useful, and don't set `Color`!

## Avahi
    avahi-browse --all --ignore-local --resolve --terminate  # services & hosts running on LAN
    sudo systemctl status avahi-daemon.service

## dhcpcd
    sudo dhcpcd wlwg111v2
    sudo ls /var/lib/dhcpcd/
    systemctl status nordvpnd.service
    systemctl list-unit-files | grep dhcpcd

DHCPCD(8)

## ss
    ss -aO > $machLg/network/ss-$(date +%y%m%d-%H%M)

SS(8)

## hostnames
    https://localhost/

`/etc/hosts` defines various local standards

## NetworkManager
    nmcli connection delete Jo-OPPO-A76
    nmcli connection delete Jo-X10II
    nmcli connection delete cafezoide
    nmcli connection up uuid 0b2a10d5-d801-4c46-bfc6-392f6d77cd01
    nmcli connection up uuid 667c759d-382a-4875-9021-2258cdba8dad
    nmcli connection up uuid 9348d395-9e92-45a5-9b4b-5fc9e7b6a472
    nmcli device wifi connect cafezoide password <pw>
    nmcli device wifi connect Jo-MotoG86 password <pw>
    nmcli device wifi connect Jo-X10II password <pw>
    sudo grep -r '^psk=' /etc/NetworkManager/system-connections/
    sudo ls /etc/NetworkManager/system-connections/
    systemctl status NetworkManager
    systemctl status NetworkManager-dispatcher

### applet
    nm-applet &
    pgrep nm-applet

can fail to start after waking system

## systemd-resolved
    resolvectl query archlinux.org
    systemctl status systemd-resolved.service

# packages
    $AjB/bashrc-console
    checkrebuild
    expac --timefmt='%Y-%m-%d %T' '%l\t%n' | sort | tail -n 500 > $machLg/pacman/expac-500.log  # 500 most recent installs
    grep -iE 'installed|upgraded' /var/log/pacman.log | xcol hplip
    pacfinder

- Arch Linux Package Maintainers
- downgrade

## AUR
    archcanary
    chAPDs <AUR_package>
    for A in ~/Arch/AUR ~/Arch/AURdev-clone ~/Arch/AURdev-make; do ls $A; done

### Aura
    aura --help
    i aura
    sudo aura -Aakux --devel > n  # just for info

### auracle-git
    auracle -h
    auracle --version
    auracle sync  # checks for updates (not `*-git` packages)

### ks-aur-scanner
    aur-scan scan <package_directory>  # detailed report
    aur-scan system  # all installed AURs, quick info

### paru
    sudo rm -r ~/.cache/paru/*

- `paru` (= `paru -Syu`)
- `paru --gendb` is required to include `*-git` packages
    1. `paru -Qua` lists AURs to update
    1. `paru -Sua` updates AURs

### Pikaur
    :Man pikaur
    pikaur -h  # --help
    pikaur -h -S  # --sync
    pikaur -Syu  # wants pw, offers to redo if connection fails
    r ~/.local/share/pikaur/aur_repos/
    ~/.config/pikaur.conf

- `-a` (`--aur`) only AUR packages will be upgraded, but wants to downgrade `auracle-git`
- `--devel` doesn't reliably offer upgrades
- `--no-edit` don't offer to edit the PKGBUILD

#### cache
    sudo rm -r ~/.cache/pikaur  # it'll get rebuilt
    sudo du -hs ~/.cache/pikaur

can be many GB's

### trizen
    bm trizen
    trizen  # trizen --help
    trizen -C trizen

### yay
- fuzzy searches for packages (try `yay paru`)
- reports installed but abandoned, unmaintained, and outdated AUR's
- updates AURs
- `yay > pw`

## coreutils
    :r!pubc coreutils
    [ b2sum base32 base64 basename basenc cat chgrp chmod chown chroot cksum comm cp csplit cut date dd df dir dircolors dirname du echo env expand expr factor false fmt fold groups head hostid id install join link ln logname ls md5sum mkdir mkfifo mknod mktemp mv nice nl nohup nproc numfmt od paste pathchk pinky pr printenv printf ptx pwd readlink realpath rm rmdir seq sha1sum sha224sum sha256sum sha384sum sha512sum shred shuf sleep sort split stat stdbuf stty sum sync tac tail tee test timeout touch tr true truncate tsort tty uname unexpand uniq unlink users vdir wc who whoami yes

## Flatpak
    /var/lib/flatpak/exports/bin
    org.keepassxc.KeePassXC &

## groups
```bash
pacman -Qg base-devel  # lists packages installed
pacman -Sg base-devel  # lists all
```

## package database locked
    pgrep pacman  # to ensure it's not running
    sudo rm /var/lib/pacman/db.lck  # delete the stale lock

## pacman
    /etc/pacman.conf
    :Man pacman
    checkupdates
    fd neovim /var/cache/pacman/pkg
    pacman <operation> [options] [targets]
    pacman -Qdt  # lists all orphans
    pacman -Qq sd > ~/pacman_sd
    pacman -Qqs xfce
    pacman -Qu | grep -Eo '^[^ ]+' | xargs pacman -Si | grep -E 'Name|Depends On' | grep -B1 'nodejs-lts-jod'
    pacman -Sy archlinux-keyring  # refreshes it
    pacman -v  # --verbose - lists local paths
    pubc pacman
    sudo du -sh /var/cache/pacman/pkg
    sudo pacman -U package.pkg.tar.xz
    sudo pacman -Rs <packagetoremove>

- `/var/log/pacman.log` only gets written at end of Pikaur
- pacman(8)

### find package owner of /usr/bin/not
- `pacman -Qo not` only if `not` is installed
- `sudo pkgfile -u` then `pkgfile not`
- `sudo pacman -Fy` then `pacman -F not`

### keys - archlinux-keyring
    /usr/share/pacman/keyrings/archlinux-revoked
    /usr/share/pacman/keyrings/archlinux-trusted
    /usr/share/pacman/keyrings/archlinux.gpg

### keys --list-keys
    $vfv/syntax/gpgk.vim

#### DOP3040D11S
    $coAr/ml-DOP3040D11S/etc/PacmanKeys/
    gpg --homedir /etc/pacman.d/gnupg -k > $machLg/etc/PacmanKeys/$(date +%y%m%d-%H%M).gpgk

### list local and remote packages
```bash
pacman -Qqs ruby
pacman -Ss <keyword>
pacsearch <keyword>  # better search
```

### makepkg
- `-f` (= `--force`)
- `-i` (= `--install`)
- `-r` (= `--rmdeps`) remove any installed dependencies
- `-s` (= `--syncdeps`) install missing dependencies using `pacman`
- makepkg(8)

### operators
- `-F` (`--files`) query the files database
    - `-y` (`--refresh`) the master package list
- `-Q` (`--query`) (`Q ()` in `$ABno/Bash/bashrc-generic`)
    - `-e`, `--explicit` only explicitly installed packages
    - `-o` (`--owns`)
    - `-q` (`--quiet`) even omits version
    - `-s` (`--search <regexp>`)
- `-R` (`--remove`)
    - `-s` (`--recursive`)
- `-S` (`--sync`) synchronize packages from servers
    - `--needed` only install if not yet there
    - `-c` (`--clean`) remove unused packages from the cache
        - `Scc` clean out the cache
    - `-i` (`--info`) on a package
        - `Sii` shows packages depend on this package
    - `-s <regexp>` (`--search`)
    - `-u` (`--sysupgrade`)
    - `-y` (`--refresh`) refresh copy of the master package list (use with `-u`)
        - `Syy` force refresh

### paccache
    sudo paccache -k2 -qr  # --quiet --remove --keep (only 2)

- `-c`, `--cachedir <dir>`
- PACCACHE(8)

### pkgfile
    pkgfile -bl <package>  # --binaries --list

`pubc()` in `$AjB/bashrc-console`

### re-install Haskells
    pacman -Qqs haskell > ~/pacman_haskell
    sudo pacman -S $(< ~/pacman_haskell) # no installations if errors reported
    rm ~/pacman_haskell

## pactree
    i pactree

PACTREE(8)

### detailed tree
    pactree -c <package>  # coloured
    pactree -r <package>  # shows other packages that require it

# pass
```bash
pass cz
pass zou
```

- `pass init jharr@ftml.net`, then can `b ~/.password-store/.gpg-id`
- PASS(1)

# PGP
    :Man sq
    :Man sq-network

## GnuPG
    gpg --show-keys --with-colons <key>
    r ~/.gnupg
    ~/.gnupg/trustdb.gpg

GPGV(1)

### GPG(1)
    :Man gpg
    im gpg

### logs from my machines
    $coAr/ml-sbMb/jo/GnuPG/
    $coAr/ml-HPEB840G38/jo/GnuPG/

    gpg -k > $machLg/jo/GnuPG/$(date +%y%m%d-%H%M).gpgk  # $vfv/syntax/gpgk.vim

#### pubring.db
    sqlite3 ~/.gnupg/public-keys.d/pubring.db .dump > $machLg/jo/GnuPG/pubring-pkd.sql

#### trust databases
    $coAr/jo/gnupg-trustdb-n4e.txt
    gpg --export-ownertrust > $machLg/jo/gnupg-trustdb.txt

### options I/O
- `-a` (= `--armor`) create ASCII armored output
- `-o <file>` (= `--output <file>`)

### show my keys
0. `xcgpgk() { xcol 049956B6 13F327EF 37D9 54449A5C 76A5EF9054449A5C Brady expire hplip jharr pierre sprbMb trohib; }` # don't all get detected
1. all keys `gpg -k | xcgpgk`
1. secret keys `gpg -K | xcgpgk`

# scripting
    kill -9 "$(pidof perl)"

## Bash
    [ -f $DrThb/parent.lock ] && echo zero file size
    r $cLBa

### ANSI escape sequences
    $OSL/nodes/bashrc-generic

#### colours
    bash $cLBa/colours/color-bash.sh
    echo -e "\e[1m\e[95m[1m[95m\e[0m"
    echo -e "=\e[0;31m=Red=\e[0m="
    echo -e "=\e[0;32m=Green=\e[0m="
    echo -e "=\e[0;34m=Blue=\e[0m=\e[1;34m=BoldBlue=\e[0m"

### tput
- nachoparker
- tput(1)

#### cat --show-nonprinting
```bash
for c in {0..255}; do tput setaf $c; tput setaf $c | cat -v; echo =$c; done
tput setaf 95; tput setaf 95 | cat -v; echo =95
```

# spelling resources
    ss="$HOME/Arch/usr-share-spell_sources.ffl"; rhash --sha256 /usr/share/hunspell/* > $ss; rhash --sha256 /usr/share/myspell/dicts/* >> $ss; sort -o $ss $ss

## Hunspell
    /usr/share/hunspell
    i hunspell

# system
    bat -A /etc/hosts
    bm <command>  # batman (replacing man) only good in full-screen
    cat /proc/cpuinfo
    fd -tf -u -e bmp -e gif -e ico -e jfif -e jp2 -e jpeg -e jpg -e png -e sog -e tif -e tiff . /usr/share > $machLg/usr/share/imagey.ffl
    lnav /var/log  # then  Esc  to get out of weird editing mode
    swapoff -a
    swapon --show
    systeroid -T > $machLg/systeroid/$(date '+%y%m%d-%H%M').tree

- DMESG(1)
- `Qt`: `Q qt6`
- `su` > root pw for `st="$ITAb/ml-$host/systemfilessymlinks/$(date '+%y%m%d-%H%M').txt"; find / -path /home/jo -prune -o -path /mnt -prune -o -path /proc -prune -o -path /run/media -prune -o -type l -ls > $st; chown jo:jo $st`

## boot
    find /boot/vmli*  # lists available kernels
    find /dev/disk/by-designator -type l -ls

### genfstab
- as root user, `genfstab -U / >> /etc/fstab` (= `-t UUID`)
- GENFSTAB(8)

### init
    $ file /lib/systemd/systemd
    $ readlink /usr/bin/init

### mkinitcpio
    mkinitcpio -h  # --help
    mkinitcpio -H systemd  # --hookhelp
    mkinitcpio -L  # --lishooks
    mkinitcpio -V  # --version

creates an `initramfs` (initial ramdisk environment)

### UEFI?
    cat /sys/firmware/efi/fw_platform_size  # 64 is good
    ls /sys/firmware/efi/efivars  # populated is good

## build
    $ABno/etc/doas.conf
    r $OSAB $coAr
    r $machLg/etc/fstab
    rsync -irtv --delete $OSAB/ ~/Play0/OSAB
    v $OSAB $coAr

## filesystem hierarchy
    i hier

- FILE-HIERARCHY(7)
- `uf()` (= usr files) in `$OSAB/Bash/bashrc-generic)`

## fonts
    $ITccl/Ul/Linux-forArch-fonts/readme.md
    font-manager &
    xfd -fa FingerPaint-Regular &

### /usr/share/fonts/
    fd -L all-the-icons
    fd -L architects
    fd -L broot
    fd -L consolas
    fd -L nerd
    fd -L symbola

#### trees
    lsd -L --tree /usr/share/fonts > $machLg/usr/share/fonts/$(date +%y%m%d-%H%M).tree

`usf()` (`$ABno/Bash/bashrc-generic`)

### Fontconfig
    r /etc/fonts  # to explore the configuration files
    doas fc-cache -f  # regenerates the cache
    fc-list | grep Caskaydia
    fc-list | grep Deja
    fc-list | grep Lohit
    fc-list | grep OpenSans
    fc-list | grep Source
    fc-list | grep ubuntu
    fc-list -v ubuntumono
    fc-list > $machLg/usr/share/fonts/$(date +%y%m%d-%H%M).fclist

#### fc-scan
    fc-scan /usr/share/fonts/ubuntu/UbuntuMono-R.ttf

In a folder of possible fonts, to check if any are already installed: `for font in $(ls); do fc-list $font; done`

### fontpreview
    fontpreview -h

uses `fzf`

### fun
- Headhunter
- Henny Penny
- HVD Steinzeit
- icomoon

## KDE - Plasma keyboard shortcuts - Fr
`ctrl+win` = suivi de la souris
`win+echap` = `surveillance du système` (= `plasma-systemmonitor`)

## locale
    i localectl

`~/.config/fcitx5/profile` input method framework

## mimeapps
    /usr/share/applications/mimeinfo.cache
    gio yime
    handlr -h
    handlr get .png
    handlr list  # neatly presented [Default Applications] (requires  ~/.config/mimeapps.list)
    mimeo -h
    mimeo -m <fileToOpen>  # reports mimetype
    ~/.config/mimeapps.list  # the default applications
    ~/.local/share/applications/mimeapps.list  # empty, deprecated

## monitoring
    btop

IOSTAT(1)

## pscircle
    cd $ITmUlLA; fd pscircle
    pscircle --output="pscircle-$(date +%Y%m%d%H%M%S).png" --output-height=2600 --output-width=4600

### BpyTOP
    bpytop  # supersedes  bashtop

#### keybinds
    shift+h = F1

##### sorting columns
    b = left = previous
    n = right = next

##### tree view
    e toggles it
    spacebar toggles open/closed a branch

## security
umask(2)

### ClamAV
    sudo freshclam
    systemctl status fangfrisch.timer

### groups
    cat /etc/group  # list all groups on the system
    id jo  # show uid, gid, and groups for jo

### PAM
    /etc/security/faillock.conf

from a superuser `faillock --user jo --reset` if in a hurry

### passwd
    passwd -h  # --help

PASSWD(1)

#### --status
    sudo passwd -aS | sort  # --all (users)
    sudo passwd -S  # (of root)

but can never actually see a pw

### Sudo
- `$ABno/etc/sudoers` sets `insults` (not for `su`)
- SUDO(8)

## sizes
    sudo du -h --max-depth=1 /usr
    sudo du -h --max-depth=1 /usr/share
    sudo du -sh /boot /etc /home /root /usr

## su
- `sl` (`$ABno/Bash/bashrc-generic`)
- SU(1)

## systemd
    sysz  # fzf systemctl

SYSTEMCTL(1)

### journalctl
    journalctl | grep Consumed

backed up in `$AjB/bash_profile`

## time
    sudo hwclock --show

### timedatectl
    sudo timedatectl set-timezone Europe/Paris
    timedatectl

TIMEDATECTL(1)

## X
    $ABjo/wm/Xresources/Xresources
    slock  # unlocks when correct user pw is entered
    XF86Sleep
    ~/.local/share/xorg/Xorg.0.log

### .desktop
    fd -tf .desktop $OSAB
    locate -r '\.desktop$' > $machLg/desktops.txt
    r /usr/share/applications
    rg Exec= /usr/share/applications  # check others

### notification - Dunst
    $ABjo/wm/dunstrc

to get `org.freedesktop.Notifications` back, `pkill xfce4-notifyd`

### REISUB
1. `alt-sysrq+r` unRaw the keyboard
1. `alt-sysrq+e` tErminate all processes
1. `alt-sysrq+i` kIll all processes
1. `alt-sysrq+s` Sync (flush data)
1. `alt-sysrq+u` Unmount all
1. `alt-sysrq+b` reBoot

- "busier" reversed
- "Reboot Even If System Utterly Broken"

### windows managers
    xrandr --output DVI-0 --auto --primary --output VGA-0 --auto --left-of DVI-0

#### awesome
    $coAr/build/mb-.../jo/awesome/rc.lua
    modkey+c = c:kill()
    modkey+p = hotkeys_popup

#### Openbox
    $Obc/autostart/autostart
    $Obc/schema.pl
    openbox --reconfigure

`XDG_CURRENT_DESKTOP` ain't set

##### rc
    $Obc/rc/rc-generic.xml
    Alt+Space => show client menu for active window
    Ctrl+Alt+arrows => move to desktop
    Shift+Alt+arrows => move to desktop, bringing current window along
    win+1 => move the window to monitor 1
    win+2 => move the window to monitor 2
    win+a => Galculator
    win-d => ToggleShowDesktop
    win-f => ToggleMaximize
    win-F1-4 => GoToDesktop 1-4
    win-k => keepassxc
    win-o => $Obc/rc/fixCopyQ.sh
    win-r => Resize
    win-u => urxvt
    win-S-Left/Right/Up/Down => DirectionalCycleWindows <direction>
    win+t => last tmux buffer to X11 clipboard

##### tint2
    $Openbox/tint2rc
    killall -SIGUSR1 tint2  # reloads

### Xfce
    o $XDG_CACHE_HOME
    o $XDG_CONFIG_HOME
    o $XDG_CONFIG_DIRS
    ~/.config/autostart/Alacritty.desktop

`xn` defined in `$AjB/bashrc-wm`

#### Conky
    ~/.config/autostart/Conky.desktop
    killall -9 conky; pgrep conky; conky  # resets it

#### xfce-perchannel
    rsync -irtv --delete ~/.config/xfce4/xfconf/xfce-perchannel-xml/ $machLg/jo/xfce/perchannel
    ~/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-keyboard-shortcuts.xml
    ~/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-panel.xml

# terminal
    /etc/grc.conf
    doas fgconsole  # reports tty number
    neofetch
    o $PAGER
    o $TERM
    o $TERM_PROGRAM
    watch -n1 "date '+%D%n%T' | figlet -k"

## Alacritty
    $ABnm/../alacritty.toml

scroll don't work in `tmux`

## colours
    bash $cLBa/colours/256/BR-color256.sh
    bash $cLBa/colours/256/SE269077-numbers-ordered.sh
    bash $cLBa/colours/awk-rgb-test.sh  # nice one-line gradient
    colorscript -r  # shell-color-scripts
    terminal-colors  # shows what the terminal can do (console only 8 colours)
    terminal-colors -l  # with #xxxxxx's
    terminal-colors -o  # ANSI escape codes

### using tput
    $OSL/nodes/bashrc-generic
    bash $cLBa/colours/256/SO-BrunoBronosky.sh
    bash $cLBa/colours/256/SE269077-FHauri.sh
    bash $cLBa/colours/ss64.sh
    bash $cLBa/colours/tripleee+isntn.sh

## FIGlet
    figlet Joseph Harriott
    watch -n1 "date '+%T'|figlet" # clock

- figlet(6)
- `-t` selects terminal width (instead of `-w 80` default)

### fonts
    ft  # $ABno/Bash/bashrc-generic

`showfigfonts Deauram > ~/FIGletFonts.txt; sed -i 's/ \+$//' ~/FIGletFonts.txt` then reduced and copied to `$cLBa/FIGletFontsDeauram.txt`

## termdown
    termdown --help | mo
    termdown -b 10

## urxvt
    $ABjo/wm/terminal/urxvt/keystrokes.md
    Alt+s --> urxvt-searchable-scrollback
    appres urxvt
    rxvt-unicode

## keystrokes - autocomplete-ALL-the-things
    M-C-slash  => word-complete
    M-question => fuzzy-complete
    M-quotedbl => skeleton-complete

## keystrokes - font resizing
    C+- => smaller
    C++ => bigger
    C+= => reset
    C+? => show

## keystrokes - searching
    Alt+s => scrollback search

### keyboard-select
    Alt+e => keyboard-select:activate

- Cursor movements don't work in `cmus`, `neomutt pager`, or `nnn`.
- Right end of status line shows "Bot" when it's active.

## test fonts
    Ctrl-Shift-leftClick
    gets weird sizes, and doesn't work in tmux
    printf '\e]710;%s\007' "xft:Hack:Bold:pixelsize=12"
    printf '\e]710;%s\007' "xft:UbuntuMono:Bold:pixelsize=12"
    printf '\e]710;%s\007' "xft:Consolas:Bold:pixelsize=12"

## tmux
    :display-message -p "#{version}"

TMUX(1)

### key binds
    $OSL/nodes/terminal-tmux/tmux.conf
    $machLg/terminal/tmux/
    C-a :  # command prompt
      $ 3       # rename current session to 3
      new -s 1  # new session named 1
      selectp -t 0
      selectw -t 0:0
    C-a ?  # list-keys -Na
    C-a <  # display-menu
    C-a >  # display-menu
    C-a ~  # show-messages (q to quit)
    C-a t  # time (q to quit)

- `a-m` begins `set mouse`
- `c-a c-s` begins `easycopy` (`tmux-copy-toolkit`)
- `send-keys` can't decode a Bash environment variable

#### buffers
    C-a ]  # paste-buffer -p
    C-a #  # list-buffers
    C-a =  # choose-buffer -Z

#### for copying
    C-a C-f  # extrakto
    C-a F    # fingers mode

##### copy mode
    C-a [  # copy-mode
    C-a e  # easycopy
    C-a P (C-p)  # quickopen (abspath, URL)
    Enter  # quits
    Pg Up/Dn

##### copytk mode
    j  # easymotion forward
    k  # easymotion backward
    n  # easymotion lines
    s  # easymotion
    S  # copytk mode

#### session window pane
    M-PgDn/PgUp  # (= C-a (/) ) previous/next session

##### panes
    C-a C-o  # Rotate through the panes
    C-a M-1  # switch to even-horizontal layout
    C-a M-2  # switch to even-vertical layout
    C-a M-3  # switch to main-horizontal layout
    C-a M-4  # switch to main-vertical layout
    C-a M+arrow  # resize by 5
    C-a q  # show numbers
    C-a {  # swap-pane -U
    C-a }  # swap-pane -D
    C-a z  # toggle zoom
    C-a q  # display-panes
    C-a { / }  # swap-pane -U / -D
    C-a Space  # next-layout (of 5 defaults)

##### windows
    C-a w  # choose window from a list
    M-n  # (= C-a n ) select window n

## virtual consoles
    stty -a
    tput works

- `$TERM` is set to `linux`
- can login concurrently to `jo`
- `ctrl+alt+f2` anywhere brings up getty for virtual console `tty2`

## WezTerm
    $ABjo/term/wezterm.lua
    wezterm show-keys --lua > $ITref/WezTerm-show-keys.lua

# text wrangling
    $GRs/CP/vim/vim/README.md
    :s#/mnt/SDU3D1TB/Dropbox/JH/core/TextNotes#    $TeNo
    o $EDITOR
    o $VISUAL

## CopyQ
    bm copyq
    pgrep copyq
    copyq help | mo
    ~/.local/share/copyq/copyq/copyq.log

## vi
    n $ITref/CP/encoding/textWrangling-vi

### vim variants
    rsync -irtv --delete $vimfiles/ ~/Play0/vfb

#### Nvim
    /usr/share/nvim/runtime/doc/help.txt
    /usr/share/nvim/runtime/doc/treesitter.txt
    /usr/share/nvim/runtime/filetype.lua
    /usr/share/nvim/runtime/lua/vim/filetype.lua
    C /usr/share/nvim/runtime/ftplugin
    C /usr/share/nvim/runtime/syntax
    nn  # $AjB/bashrc-console
    r ~/.vimswap
    r /usr/share/nvim/runtime

- nvim-treesitter shared objects: `ls ~/.local/share/nvim/lazy/nvim-treesitter/parser`
- NVIM(1)

##### log file
    :echo $NVIM_LOG_FILE
    ~/.local/state/nvim/log

##### stdpath
    r ~/.cache/nvim        " =vim.fn.stdpath('cache')
    r ~/.config/nvim       " =vim.fn.stdpath('config')
    r ~/.local/share/nvim  " =vim.fn.stdpath('data')

#### Vim
    $ABjo/textEdit/Vim/vimrc
    i vim
    n ~/.vimswap
    r $vimfiles

##### gVim
    gvim --help | mo
    gvim -geom 200  # height parameter is omitted as it's having no effect

##### installation files - from  Arch  packages
    /usr/share/vim/vimfiles/syntax/conkyrc.vim
    r /usr/share/vim/vimfiles/syntax

##### installation files - from  vim-runtime
    /usr/share/vim/vimfiles/archlinux.vim
    r /usr/share/vim/vim91/pack/dist/opt/
    C /usr/share/vim/vim91/ftplugin/
    C /usr/share/vim/vim91/syntax/
    C /usr/share/vim/vim91

# web serving
    /etc/php/php.ini
    $machLg/etc/hosts/more

## Caddy
    /etc/caddy/Caddyfile
    caddy build-info | mo
    r $HOME/.config/caddy  # configuration directory
    r $HOME/.local/share/caddy  # data directory
    systemctl status caddy.service

