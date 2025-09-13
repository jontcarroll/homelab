## Generate SSH Keys
ssh-keygen -t ed25519 -C "user@client-machine"
ssh-copy-id root@xxx.xxx.xxx.xxx


## Mount SMB

Create credentials:
```
sudo touch /root/.smbcredentials
sudo chmod 600 /root/.smbcredentials
```
```
# /root/.smbcredentials:

username=value
password=value
domain=value
```

Add to /etc/fstab:
```
//10.0.0.50/media /mnt/media cifs vers=3.0,credentials=/root/.smbcredentials,uid=1000,gid=1000
```

## Apply permissions only to files
```
find . -type f -print0 | xargs -0 -I {} chmod 644 {}
```