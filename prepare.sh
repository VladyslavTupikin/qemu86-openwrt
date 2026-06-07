#!/bin/bash

set -x

rm -f ./*img
rm -f ./*qcow*
rm -f ./*tar
rm -f ./*gz

cp /home/dk/openwrt/bin/targets/x86/generic/openwrt-x86-generic-generic-squashfs-combined.img.gz ./

gunzip openwrt*img.gz

qemu-img convert -f raw -O qcow2 openwrt-x86-generic-generic-squashfs-combined.img openwrt.qcow2
