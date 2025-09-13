# Common Proxmox Commands

## SATA Disk passthrough

```
# Find disk id
ls -l /dev/disk/by-id/

# Attach to VM by disk id
qm set 1234 -scsi1 /dev/disk/by-id/ata-Samsung_SSD_860_EVO_4TB_S45JNB0M201909V,cache=none,discard=on,iothread=1
```

### Inside the VM:

Partition drive 
```
sudo fdisk /dev/sda
n
w
sudo mkfs.ext4 /dev/sda1
```

Mount EXT4 Partition
```
sudo nano /etc/fstab
/dev/sda1 /mnt/{path} ext4
```




## After Cloning a Linux VM:

Change hostname: 

```
sudo nano /etc/hosts
```

Reset Machine Id:

```
rm -f /etc/machine-id /var/lib/dbus/machine-id
dbus-uuidgen --ensure=/etc/machine-id
dbus-uuidgen --ensure
```

regenerate ssh keys:
```
regen ssh keys
sudo rm /etc/ssh/ssh_host_*
pvdipvpvlv
```

## Expanding LVM
See: https://pve.proxmox.com/wiki/Resize_disks

1) Oncrease/resize disk from GUI console
2) Extend physical drive partition

```
# Check free space
sudo fdisk -l

#Extend physical drive partition
growpart /dev/sda 3 

# See physical drive
pvdisplay

# Instruct LVM that disk size has changed
sudo pvresize /dev/sda3

# Verify physical drive has changed
pvdisplay
```



3) Extend  Logical volume 
```
# View starting LV
lvdisplay

# Resize LV to fill remaining free space
sudo lvextend -l +100%FREE /dev/ubuntu-vg/ubuntu-lv

# Verify
lvdisplay
```


4) Resize Filesystem
```
resize2fs /dev/ubuntu-vg/ubuntu-lv

# Verify
fdisk -l
```


## Map /dev/net/tun to LXC 
```
nano /etc/pve/lxc/<nnn>.conf

lxc.cgroup.devices.allow: c 10:200 rwm
lxc.mount.entry: /dev/net dev/net none bind,create=dir
```



## Mount CIFS share to LXC container 
```

# fstab entry
//10.1.1.20/media/ /mnt/lxc_shares/media-library cifs _netdev,x-systemd.automount,noatime,uid=100000,gid=110000,dir_mode=0770,file_mode=0770,credentials=/root/.smbcredentials 0 0

# Mount to container
pct set {VMID} -mp0 {STORAGE_NAME}:10,mp=/path/in/container

```

## Mount USB
1) Create a mount point (a directory). This can be anywhere, but the typical place is a subdirectory under /mnt. For discussion, let's use /mnt/backups as the mount point.

2) Plug in and format the drive. I will assume ext4 for the steps below.

3) Determine the UUID of the drive.
```
ls -l /dev/disk/by-uuid

or

lsblk -f
```
The UUID will look like...
063c75bc-bcc6-4fa5-8417-a7987a26dccb

4) Add an entry in /etc/fstab using the UUID to mount the drive when the system boots:

```
UUID=063c75bc-bcc6-4fa5-8417-a7987a26dccb /mnt/backups ext4 defaults,noatime,nofail 0 2
```

The USB now will be mounted when the system boots up, and can be mounted manually with the mount command.

mount -a