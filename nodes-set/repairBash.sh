# vim: fdl=2 sw=2:

# source $ABno-set/repairBash.sh

#=> 0 prepare
source ../nodes/m-HPEB840G37/Bash_start
source ../nodes/Bash/export-Arch

# #=> 1 repair jo Bash
# read -p 'Going to fix symlinks for  jo! '
# source cli.sh        # $ABno-set/cli.sh
# source jo-0-Bash.sh  # $ABno-set/jo-0-Bash.sh
# echo '- now reboot'

# #=> 2 repair jo more
# source jo-1-encoding.sh  # $ABno-set/jo-1-encoding.sh

#=> 1 repair root
read -p 'Going to fix symlinks for  root! '
if [[ $TERM =~ tmux ]]; then
  source cli.sh   # $ABno-set/cli.sh
  source root.sh  # $ABno-set/root.sh
  echo '- now reboot'
else
  echo "Run this from tmux!"
fi

