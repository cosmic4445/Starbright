#!/bin/sh
set -e
cd "$(dirname "$0")"

lb clean 2>/dev/null || true

lb config \
	--distribution trixie \
	--architectures amd64 \
	--archive-areas "main contrib non-free non-free-firmware" \
	--binary-images iso-hybrid \
	--image-name starbright \
	--iso-application "Starbright" \
	--iso-publisher "Starbright" \
	--iso-volume "Starbright 0.1" \
	--bootappend-live "boot=live components quiet splash live-config.username=starbright live-config.hostname=starbright"

mkdir -p config/bootloaders
for loader in grub-pc isolinux; do
	if [ -d "/usr/share/live/build/bootloaders/$loader" ] && [ ! -d "config/bootloaders/$loader" ]; then
		cp -r "/usr/share/live/build/bootloaders/$loader" config/bootloaders/
	fi
done
if [ -d config/bootloaders/isolinux ]; then
	find config/bootloaders/isolinux -name 'splash.png' -exec cp assets/boot/splash-640.png {} \;
	find config/bootloaders/isolinux -name 'splash.svg*' -exec cp assets/boot/splash-640.svg {} \;
fi
if [ -d config/bootloaders/grub-pc ]; then
	find config/bootloaders/grub-pc -name 'splash.png' -exec cp assets/boot/splash-1920.png {} \;
	find config/bootloaders/grub-pc -name 'splash.svg*' -exec cp assets/boot/splash-1920.svg {} \;
fi

chmod +x config/hooks/normal/*.hook.chroot
lb build
ls -lh ./*.iso
