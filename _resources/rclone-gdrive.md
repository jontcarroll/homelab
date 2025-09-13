Install rclone
```
curl https://rclone.org/install.sh | bash
apt install fuse3
```

Config rclone
```
rclone config
```

* choose google drive and leave everything blank

* Tunnel port 127.0.0.1:53682 using PuTTy

* Visit SSO url to authenticate rclone

List files
```
rclone ls remote:
```


Mount temporarily:
```
rclone mount gdrive: /mnt/gdrive/ --allow-other --cache-db-purge --poll-interval 10m
```

Install as service
```
cd /etc/systemd/system
nano gdrive.service

[Unit]
Description=rclone for gdrive
AssertPathIsDirectory=/mnt/gdrive
After=networking.service

[Service]
Type=simple
ExecStart=rclone mount --config=/root/.config/rclone/rclone.conf rohan:Proxmox /mnt/gdrive --allow-other --cache-db-purge --poll-interval 10m --allow-non-empty
ExecStop=/bin/fusermount -u /mnt/gdrive
Restart=always
RestartSec=10

[Install]
WantedBy=default.target
 
```

```
systemctl enable gdrive.service
systemctl start gdrive.servce
```

