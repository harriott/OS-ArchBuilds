vim: nospell:

    $OSAB/QR/encoding.md

    $CPenc/dpl/Perl/scratch.pl
    $ABjo/gitconfig
    /usr/lib/tree_sitter
    archlinux-java status
    bluefish -v
    r ~/.cache/hugo_cache
    yj -ty <file.toml >file.yml
    za $ITref/CP/encoding/cheatsheet-a5.pdf &  # emmet

# bat
    $ABjo/bat.conf
    b <codeFile>  # syntax'd cat ($ABno/Bash/bashrc-generic)
    pb <codeFile>  # (prettybat) also reformatted

# ffmpeg
    $AjB/bashrc-wm

FFMPEG(1)

## audio convert
    f=sox.flac; ffi $f -c:a libvorbis -aq 4 ${f%.*}.ogg
    for f in *.flac; do ffi "$f" -c:a libvorbis -aq 4 "${f%.*}.ogg" ; done
    for f in *.oma; do ffi "$f" -c:a libvorbis "${f%.*}.ogg" ; done  # at default VBR quality 3
    for f in *.rmj; do ffi "$f" -c:a libvorbis -aq 4 "${f%.*}.ogg" ; done
    for f in *.wma; do ffi "$f" -c:a libvorbis -aq 4 "${f%.*}.ogg" ; done
    for f in *.wma; do ffi "$f" -c:a libvorbis -aq 4 -map 0:a "${f%.*}.ogg" ; done  # no hidden video
    for f in *.wav; do ffi "$f" -c:a libvorbis -aq 4 "${f%.*}.ogg"; rm "$f"; done
    for f in *; do ffi "$f" -b:a 128K -vn "${f%.*}.mp3" ; done

### from m4a
    for f in *.m4a; do ffi "$f" -c:a libvorbis -aq 4 "${f%.*}.ogg" ; done

VBR quality 4 is closer to the original size

## ffprobe
    ffprobe -h | mo
    i ffprobe

FFPROBE(1)

# gnuplot
    ff $ITref/CP/gnuplot/gnuplot_info-colornames.jpg
    gnuplot -e 'show linetypes' 2> $coAr/gnuplot-linetypes.txt
    gnuplot -e 'show palette colornames' 2> $coAr/gnuplot-colornames.txt
    za $ITref/CP/documenting/gnuplot/Gnuplot_5_4.pdf
    za $ITref/CP/documenting/gnuplot/gpcard.pdf

GNUPLOT(1)

# JavaScript
    r /usr/lib/node_modules/corepack/shims

## Node.js
    node -h
    node -v

### npm
    $HOME/.npmrc
    r ~/.npm-global
    ~/.npm/_logs

#### mapscii
    mapscii

##### control
- `a`/`z` = zoom in/out
- arrows scroll around
- mouse
- `q` = quit

#### wikit
    wikit -l fr mois -a | less
    wikit mooji -b

open Wikipedia page in browser from terminal

# Pandoc
    $onGH/pandoc-templates/README.markdown
    i pandoc

# Perl
    r ~/.cpanm
    r ~/perl5/lib/perl5/x86_64-linux-thread-multi/.meta
    whereis perl

# Python
    /usr/bin/pip
    i python
    r /usr/lib/python3.14/site-packages

## pipx
    r ~/.local/bin/
    r ~/.local/pipx/venvs/

## Pygments
- PYGMENTIZE(1)
- `pz` (`$ABno/Bash/bashrc-generic`)

## uv
    uv tool install <package>

### directories
    ~/.cache/uv  # dependencies
    ~/.local/bin  # Python & tool executables
    ~/.local/share/uv/python  # Python versions
    ~/.local/share/uv/tools

# Ruby - gem list
```bash
gem list --no-versions | tr '\n' ' ' | xcol bundler github-pages jekyll liquid
rv=$(ruby -v); gem list > "$machLg/ruby${rv:5:1}${rv:7:1}${rv:9:1}.gems"  # using  $vfv/syntax/gems.vim
```

includes system-wide gems

## bundler
    /usr/bin/bundle version
    whereis bundle
    ~/.local/share/gem/ruby/3.4.0/bin/bundle

package is `ruby-bundler`

# Ruby - rbenv
    $AjB/bashrc-console
    du -h --max-depth=0 ~/.rbenv/versions/4.0.5/
    r ~/.rbenv/versions
    rbenv versions  # reports from  ~/.rbenv/version
    whereis gem  # RubyGems

# Ruby - ruby
    du -h --max-depth=0 /usr/lib/ruby/
    r /usr/lib/ruby  # from  extra/x86_64/ruby

## gems
```bash
r ~/.local/share/gem
r $GEM_HOME  # exported from  $AjB/bashrc-console
```

# Rust
    r ~/.cargo/bin

## didyoumean
    dym better
    i dym

spelling corrector

