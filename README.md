# Create VM with cloud init ubuntu ISO

## Requisities

1. Download Ubuntu cloud init iso, ex. Ubuntu 24:

```sh
curl https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img
```

2. Create folder /var/lib/libvirt/downloads

```sh
sudo mkdir -p /var/lib/libvirt/downloads
```

3. Copy downloaded img file to /var/lib/libvirt/downloads

```sh
curl https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img -o noble-server-cloudimg-amd64.img
```

4. Launch command `create-vm.sh` to create `cp1-vm` named vm, with 20GB HD + 8GB Ram + 4CPU

```sh
./create-vm.sh cp1-vm 20 8 4
```