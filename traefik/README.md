
Initial setup:

```
mkdir traefik
cd traefik
mkdir data
cd data
touch acme.json
chmod 600 acme.json
touch traefik.yml
```

Generate Basic Auth:

```
sudo apt update
sudo apt install apache2-utils
```
```
echo $(htpasswd -nb "<USER>" "<PASSWORD>") | sed -e s/\\$/\\$\\$/g

*or*

echo $(htpasswd -nB USER) | sed -e s/\\$/\\$\\$/g
```

```
RSYNC:
rsync -a --no-perms ./data strider@rohan-portainer.lan:/appdata/traefik/ -v
rsync -a --no-perms ./data/config.yml strider@rohan-portainer.lan:/appdata/traefik/data/ -v
rsync -a --no-perms ./data/traefik.yml strider@rohan-portainer.lan:/appdata/traefik/data/ -v
```