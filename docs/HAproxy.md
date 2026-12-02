### Installing HAProxy

## Enable the dedicated Repo
```sh
curl https://haproxy.debian.net/haproxy-archive-keyring.gpg \ --create-dirs --output /etc/apt/keyrings haproxy-archive-keyring.gpg

echo deb "[signed-by=/etc/apt/keyrings/haproxy-archive-keyring.gpg]" \ https://haproxy.debian.net trixie-backports-3.4 main \ > /etc/apt/sources.list.d/haproxy.list
```

## Install 
```sh
apt-get update

apt-get install haproxy=3.4.\*
```
## Configure

# Stats Frontend config

#balancer01a
```sh
frontend stats
    mode http
    bind 172.22.33.21:8404
    stats enable
    stats uri /stats
    stats refresh 10s
    # ? stats admin if LOCALHOST
```
#balancer01b
```sh
frontend stats
    mode http
    bind 172.22.33.22:8404
    stats enable
    stats uri /stats
    stats refresh 10s
```

# Web Frontend config
```sh
frontend updraft.veloc.com
  #Set the proxy mode to http (layer 7) or tcp (layer 4)
  mode http
   
  #Receive HTTP traffic on all IP addresses assigned to the server at port 80
  bind :80
   
  #choose the default pool of backend servers
  default_backend web_servers
```
# Web Backend config
```sh
backend web_servers
  mode http
  balance roundrobin
  server web01 172.22.33.25:80 check
  server web02 172.22.33.26:80 check
  server web03 172.22.33.27:80 check
```