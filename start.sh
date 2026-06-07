#!/bin/bash

qemu-system-x86_64 \
    -enable-kvm \
    -M pc-q35-11.0 \
    -audio none \
    -drive file=openwrt.qcow2,format=qcow2 \
    -net nic,model=virtio \
    -net user,hostfwd=tcp::8080-:80 \
    -netdev tap,id=net0,ifname=tap0,script=no,downscript=no \
    -device virtio-net-pci,netdev=net0,mac=DE:AD:BE:EF:CA:FE 
