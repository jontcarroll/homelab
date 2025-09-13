NVIDIA HW Transcoding Guide:

Configure NVIDIA repo:
```
curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey | sudo gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg \
  && curl -s -L https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list | \
    sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#g' | \
    sudo tee /etc/apt/sources.list.d/nvidia-container-toolkit.list \
  && \
    sudo apt-get update
```

Install toolkit
```
sudo apt-get install -y nvidia-container-toolkit
```

Configure docker runtime:
```
sudo nvidia-ctk runtime configure --runtime=docker
```

Restart Docker:
```
sudo systemctl restart docker
```

Install additional drivers/packages
```
sudo apt search nvidia-driver

sudo apt install nvidia-headless-535-server -y

sudo apt search nvidia-encode

sudo apt install libnvidia-encode-535-server -y

sudo apt search nvidia-utils

sudo apt install nvidia-utils-535-server
```

Get GPU ID for plex
```
nvidia-smi -L
```