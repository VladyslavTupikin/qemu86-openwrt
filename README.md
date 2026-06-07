# qemu86-openwrt

## Building OpenWRT

### Prepare OpenWRT for building
```
git clone https://github.com/openwrt/openwrt.git
cd openwrt
git checkout openwrt-24.10

./scripts/feeds update -a
./scripts/feeds install -a
```

### Enable next packages as built-in
```
make menuconfig V=sc
```

```
CONFIG_PACKAGE_kea-admin=y
CONFIG_PACKAGE_kea-ctrl=y
CONFIG_PACKAGE_kea-dhcp-ddns=y
CONFIG_PACKAGE_kea-dhcp4=y
CONFIG_PACKAGE_kea-dhcp6=y
CONFIG_PACKAGE_kea-lfc=y
CONFIG_PACKAGE_kea-libs=y
```

### Build x86 image

```
make world -j15 V=sc
```

## Host configurations
```
sudo ip link add name br0 type bridge
sudo ip tuntap add dev tap0 mode tap user $USER
sudo ip link set dev tap0 up
sudo ip link set dev tap0 master br0
sudo ip a a 192.168.2.1/24 dev br0
```

## Run OpenRT in Qemu x86

### Prepare openwrt x86 image for qemu env
```
# Please,check proper path to image, can be hardcoded in script
./prepare.sh

```

### Launch image in qemu
```
./start.sh
```


### Configure network connectivity with host in Qemu OpenWRT window
```
ip a a eth1 192.168.2.2/24 dev eth1

ping 192.168.2.1
```