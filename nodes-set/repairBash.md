    vim: fdl=2:

    $ABno-set/repairBash.md

# 0 prepare
1. `cd /mnt/SDU3D1TB/Dropbox/IT/core/onGitHub/OS-ArchBuilds/nodes`
1. `rm ~/.bash_profile` for `cp jo/Bash/profile-X ~/.bash_profile`
1. `rm ~/.bp_everywhere` for `cp jo/Bash/profile ~/.bp_everywhere`
1. `rm ~/.export-Arch` for `cp $ABno/Bash/export-Arch ~/.export-Arch` (`$ABno/Bash/export-Arch`)
1. `rm ~/.start` for `cp m-HPEB840G38/Bash_start ~/.start` (`$ABnm/Bash_start`)
1. `reboot`

# 1 repair jo
1. `source $ABno-set/cli.sh`
1. `source $ABno-set/jo-0-Bash.sh`
1. `source $ABno-set/jo-1-X11.sh`
1. `source $ABno-set/jo-2.sh`
1. `source $ABno-set/jo-3-encoding.sh`
1. `source $ABno-set/jo-4-Xfce.sh`

# 1 repair root
1. `cd /mnt/SDU3D1TB/Dropbox/IT/core/onGitHub/OS-ArchBuilds`
1. `source nodes/m-HPEB840G38/Bash_start`
1. `source nodes/Bash/export-Arch`
1. `source nodes-set/root.sh` (= `$ABno-set/root.sh`)
1. `source nodes-set/cli.sh`

