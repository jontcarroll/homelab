sudo apt update
sudo ufw disable

# Server
curl -sfL https://get.k3s.io | sh -

# Get Server Token
cat /var/lib/rancher/k3s/server/node-token

# Node
curl -sfL https://get.k3s.io | K3S_URL=https://10.0.3.1:6443 K3S_TOKEN=K10b784f321d1a43165b5727dc3d08bb1b1cd054db8feb5c04b41d377296a1c30d4::server:e4cfb59563a0470b812d4134a1bdb683 sh -

kubectl get nodes

kubectl get pods --all-namespaces