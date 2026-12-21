#!/usr/bin/env bash
# Archiso profile definition for Nullbyte (x86_64).

iso_name="nullbyte"
iso_label="NULLBYTE_$(date +%Y%m)"
iso_publisher="Nullbyte"
iso_application="Nullbyte Linux Live ISO"
iso_version="$(date +%Y.%m.%d)"
install_dir="arch"

buildmodes=('iso')
bootmodes=('bios.syslinux' 'uefi-ia32.grub' 'uefi-x64.grub')
arch="x86_64"

pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=(-comp xz -Xbcj x86)

file_permissions=(
  ["/root"]="0:0:750"
  ["/root/customize_airootfs.sh"]="0:0:755"
)
