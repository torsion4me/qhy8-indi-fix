#!/bin/bash

# Simple installation script to install the modded indi_qhy_cdd driver
# and the firmware for the old QHY8 cameras.
#
# After unzipping the file, see to open a terminal and cd into the new
# directory by
#   $ cd qhy8-mod-install
#
# then run this script
#   $ ./qhy8_mod_install.sh
#
# If you can't run it, in the terminal run the following commant
#   $ chmod +x qhy8_mod_install.sh
#
# then see to run the scirpt again
#   $ ./qhy8_mod_install.sh
#
# Bram Slagmolen, Nov 2025.
#

# rename the original indi_qhy_ccd driver
# comment this line out if you want to keep the original driver
if [ ! -f "/usr/bin/indi_qhy_ccd-original" ]; then
    echo "/usr/bin/indi_qhy_ccd-original not found."
    echo "Renaming /usr/bin/indi_qhy_ccd to /usr/bin/indi_qhy_ccd-original"
    sudo mv /usr/bin/indi_qhy_ccd /usr/bin/indi_qhy_ccd-original
fi

# copy and rename the QHY8 modded driver into the /usr/bin location
sudo cp indi_qhy_ccd_20251220 /usr/bin/indi_qhy_ccd

# make sure it has execution permissions
sudo chmod +x /usr/bin/indi_qhy_ccd

# copy the working firmware file into qhy firmware directory
# this firmware is provided via JCASTRO as is.
sudo cp v2QHY8.HEX /lib/firmware/qhy/v2QHY8.HEX
if [ ! -f "/lib/firmware/qhy/v2QHY8.HEX" ]; then
    echo "/lib/firmware/qhy/v2QHY8.HEX not found."
    echo "Copying v2QHY8.HEX to /lib/firmware/qhy/v2QHY8.HEX"
    sudo cp v2QHY8.HEX /lib/firmware/qhy/v2QHY8.HEX
fi

# cd into the qhy firmware directory
cd /lib/firmware/qhy

# rename the orininal QHY8 firmware file
sudo mv QHY8.HEX QHY8.HEX-original

# Make sure the firmware has read permissions
sudo chmod +r v2QHY8.HEX

# instead of renaming the new firmware file,
# we make a symbolic link, which act the same
sudo ln -s v2QHY8.HEX QHY8.HEX

# cd back to the install directory
cd -

# report back that we are done.
echo "DONE - best practise is to reboot the system\n"
echo "Enjoy\n"

