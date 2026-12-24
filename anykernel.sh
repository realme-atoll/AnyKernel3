### AnyKernel3 Ramdisk Mod Script
## Realme Atoll Unified Kernel (RMX2061/RMX2170/RMX3081)
## Based on osm0sis @ xda-developers

### AnyKernel setup
properties() { '
kernel.string=Realme Atoll Unified Kernel
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=RMX2061
device.name2=RMX2170
device.name3=RMX3081
device.name4=atoll
device.name5=reatoll
device.name6=realme6pro
device.name7=realme7pro
device.name8=realme8pro
device.name9=rmx2061
device.name10=rmx2170
device.name11=rmx3081
supported.versions=16-17
supported.patchlevels=
supported.vendorpatchlevels=
'; }

### AnyKernel install
BLOCK=/dev/block/bootdevice/by-name/boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

. tools/ak3-core.sh;

split_boot;
flash_boot;
flash_generic dtbo;
