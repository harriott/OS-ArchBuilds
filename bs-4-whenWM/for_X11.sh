#!/bin/bash

# softwares that require a WM

# bash $OSAB/bs-4-whenWM/for_X11.sh

if [[ ! $TERM =~ tmux ]]; then echo "Run this from tmux!"; exit; fi

set -v  # prints each statement here, including comments
shopt -s expand_aliases; source $AjB/buildy  # pikn, prs, rpdhE

read -p 'Have you run  piku?'

# #=> $TERM - rxvt-unicode - urxvt-perls
# pikn urxvt-perls  # provides keyboard-select and brings in  rxvt-unicode
# # prs urxvt-perls rxvt-unicode  # in that order

#=> $TERM - rxvt-unicode-truecolor-wide-glyphs
pikn rxvt-unicode-truecolor-wide-glyphs

#=> de - fcitx5-configtool
# for  Input Method  tray icon
pikn fcitx5-configtool
read -p '- now Alt+F3 > Fcitx 5 Configuration > Addon > Clipboard  off'

#=> de - NetworkManager - network-manager-applet
pikn network-manager-applet  # tray icon

#=> fonts
pikn font-manager
pikn xorg-xfd

#=> GPicView
pikn gpicview  # GPicView
gpicview &
read -p "Préférences > Couleurs d'arrière-plan > Normal > presque noir"

#=> hw
pikn gnome-disk-utility  # (for Menu > Accessories > Disks)
pikn localsend  # takes ages

#==> gPhoto (digital cameras)
pikn gphoto2  # brings in  libgphoto2
pikn gvfs-gphoto2  # for GNOME Files integration

#==> laptop - acpilight - configure
sudo gpasswd -a jo video  # groups jo
sudo cp $ABno/m-HPEB840G3x/etc-backlight.rules /etc/udev/rules.d/backlight.rules
#  pb /etc/udev/rules.d/backlight.rules
# after a reboot can  xbacklight -inc 12

#=> PCManFM
pikn pcmanfm
pcmanfm &
# Edit > Preferences >
#  General > Confirm before moving files into "trash can"   off-ticked
#  Volume Management > Show available options  off-ticked
#  Advanced > Terminal > urxvt
read -p ' - settings done?'

#=> softwares
pikn debian-archive-keyring  # Why?
pikn handlr-regex

#=> WAN
pikn thunar-dropbox  # menu appears in  Thunar  after q reboot

#==> NetworkManager dispatcher
sudo systemctl enable NetworkManager-dispatcher --now
sudo cp $ABno/etc/NMdispatcher-ntpd.sh /etc/NetworkManager/dispatcher.d/ntpd.sh
sudo chmod 755 /etc/NetworkManager/dispatcher.d/ntpd.sh
# vifm /etc/NetworkManager/dispatcher.d /usr/lib/NetworkManager/dispatcher.d

