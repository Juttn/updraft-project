### Installing KeepaliveD

## Install
```sh
sudo apt-get install keepalived
```
## Configure
```sh
sudo nano /etc/keepalived/keepalived.conf

#balancer01a
vrrp_instance VI_1 {
    state MASTER
    interface eth0
    virtual_router_id 51
    priority 150
    advert_int 1
    authentication {
        auth_type PASS
        auth_pass changeme
    }
    virtual_ipaddress {
        172.22.33.21/24
    }
}

#balancer01b

vrrp_instance VI_1 {
    state BACKUP
    interface eth0
    virtual_router_id 51
    priority 100
    advert_int 1
    authentication {
        auth_type PASS
        auth_pass changeme
    }
    virtual_ipaddress {
        172.22.33.22/24
    }
<<<<<<< HEAD
}
```
=======
}
>>>>>>> 78a35f9f753c08b5a9b0df92a4bf864548e6f8c2
