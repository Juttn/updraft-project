# Cloning VMs

1. Clone the VM in Proxmox and open the terminal

2. Regenerate ssh-host-keys
```sh
# generate keys
sudo ssh-keygen -A

# start ssh server
sudo systemctl start ssh
sudo systemctl status ssh
```

3. rename the host - ``sudo hostnamectl hostname [hostname]``  

4. edit ``\etc\hosts`` file and update localhost references
```
...
127.0.1.1	server.domain server
...
```

5. update network configuration in ``/etc/network/interfaces`
```
iface eth1 inet static
    address 172.22.33.1/24
    gateway 172.22.33.254
    dns-nameservers 1.1.1.1
```

## SSH Fingerprints

### Remove SSH Fingerprints and IDs on template VM (before cloning)
Keys and machine-id will be cleaned and regenerated upon boot of the new VM
```sh
# Delete old keys
sudo rm -f /etc/ssh/ssh_host_*

# clear machine id
sudo truncate -s 0 /etc/machine-id

# create symlink to asure usage of recreated machine id after boot
sudo rm -f /var/lib/dbus/machine-id
sudo ln -s /etc/machine-id /var/lib/dbus/machine-id

sudo poweroff
```

Convert VM to template in Proxmox afterwards

### On already cloned VMs
regenerate ssh keys / fingerprints
```sh
# Stop the SSH service (if running).
sudo systemctl stop ssh

# Delete old keys:
sudo rm /etc/ssh/ssh_host_*

# Generate new keys:
sudo ssh-keygen -A

# Restart SSH:
sudo systemctl restart ssh
```