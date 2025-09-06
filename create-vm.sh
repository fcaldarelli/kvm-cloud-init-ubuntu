#!/bin/bash

if [ $# -ne 4 ]; then
    echo "Error: Exactly 4 arguments required"
    echo "Usage: $0 <vm-name> <disksize-in-GB> <ram-in-GB> <cpu-cores-count>"
    exit 1
fi

sudo cloud-localds cloud-init.iso conf/user-data 

sudo cp cloud-init.iso /var/lib/libvirt/downloads/

sudo cp iso/noble-server-cloudimg-amd64.img /var/lib/libvirt/images/$1.qcow2

sudo qemu-img resize /var/lib/libvirt/images/$1.qcow2 $2G

sudo virt-install \
--name $1 \
--ram $3 \
--vcpus $4 \
--disk path=/var/lib/libvirt/images/$1.qcow2,format=qcow2 \
--disk path=/var/lib/libvirt/downloads/cloud-init.iso,device=cdrom \
--os-variant ubuntu24.04 \
--graphics none \
--console pty,target_type=serial \
--import
