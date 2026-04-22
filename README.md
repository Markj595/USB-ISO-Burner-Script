ISO-to-USB Burner

A lightweight Bash script designed to safely and quickly create bootable Linux USB drives on a Linux system. This script automates the manual workflow of identifying drives, unmounting partitions, and using the dd command.

Overview
While many GUI tools exist, sometimes you just want a simple terminal script that gets the job done.

Features

1- Automatic Drive Listing: Displays available drives and their sizes so you don't have to hunt for your device name.

2- Input Validation: Checks if the ISO path exists and if the target device is a valid block device before proceeding.

3- Auto-Unmount: Automatically unmounts any active partitions on the target USB to prevent "Resource Busy" errors.

4- Safety First: Includes a confirmation prompt and a clear warning before performing any destructive actions.

5- Progress Tracking: Uses the status=progress flag so you aren't staring at a blinking cursor wondering if the transfer is frozen.


How to Use

1- Make it executable:
chmod +x usb_iso_burn.sh
Run it:

sudo ./usb_iso_burn.sh

Disclaimer
This script uses the dd command (often nicknamed "Disk Destroyer"). Please double-check your target drive letter. All data on the target drive will be permanently erased. Use with care!
