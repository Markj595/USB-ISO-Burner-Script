#!/bin/bash
echo "--------------------------------------------------------"
echo "--------------Marks ISO Burner Script-------------------"
echo "--------------------------------------------------------"
echo "Listing available drives..."
lsblk -o NAME,SIZE,TYPE,TRAN,MOUNTPOINT | grep -E "disk|usb"
echo "--------------------------------------------------------"

read -e -p "Enter the full path to your ISO: " ISO_PATH

if [[ ! -f "$ISO_PATH" ]]; then
    echo "Error: ISO file not found at $ISO_PATH"
    exit 1
fi

read -p "Enter the target drive letter (e.g., 'b' for /dev/sdb): " DRIVE_LETTER
TARGET_DRIVE="/dev/sd$DRIVE_LETTER"

if [[ ! -b "$TARGET_DRIVE" ]]; then
    echo "Error: Device $TARGET_DRIVE not found."
    exit 1
fi
echo "--------------------------------------------------------"
echo "--------------Marks ISO Burner Script-------------------"
echo "--------------------------------------------------------"
echo "TARGET: $TARGET_DRIVE"
echo "ISO:    $ISO_PATH"
echo "WARNING: ALL DATA ON $TARGET_DRIVE WILL BE ERASED!"
echo "--------------------------------------------------------"
read -p "Are you sure you want to continue? (y/N): " CONFIRM

if [[ "$CONFIRM" != "y" && "$CONFIRM" != "Y" ]]; then
    echo "Operation cancelled."
    exit 0
fi

echo "Unmounting partitions on $TARGET_DRIVE..."
sudo umount ${TARGET_DRIVE}* 2>/dev/null

echo "Writing image to $TARGET_DRIVE... this may take several minutes."
sudo dd if="$ISO_PATH" of="$TARGET_DRIVE" bs=4M status=progress conv=fsync

echo "--------------------------------------------------------"
echo "--------------Marks ISO Burner Script-------------------"
echo "--------------------------------------------------------"
echo "--------Success! Your bootable USB is ready.------------"
echo "--------------------------------------------------------"
echo "---------------markj595@outlook.com---------------------"
echo "--------------------------------------------------------"
