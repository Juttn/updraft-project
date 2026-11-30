# Debian
## Installation
- skip root pw to default to sudo

## Basic Packages
- curl
- gpg
- git

## Networking
Configure ``/etc/network/interfaces``

```
# This file describes the network interfaces available on your system
# and how to activate them. For more information, see interfaces(5).

source /etc/network/interfaces.d/*

# The loopback network interface
auto lo
iface lo inet loopback

# The primary network interface
allow-hotplug eth0
iface eth0 inet dhcp

# The internal interface
allow-hotplug eth1
iface eth1 inet static
    address 172.22.33.1/24
    gateway 172.22.33.254
    dns-nameservers 1.1.1.1
```

To apply changes: ``systemctl restart networking``

# Saltstack

## Config
Konfigurationsanpassungen werden unter ``/etc/salt/master.d/`` bzw. ``/etc/salt/minion.d/`` in ``.conf`` Dateien vorgenommen, welche der YAML Syntax folgen. Dabei können Optionen logisch in verschiedene Dateien aufgeteilt werden. Allerdings sollte eine Option nur **einmal** über **alle** Dateien hinweg auftauchen. Beim Einlesen wird sonst **nur** der zuletzt eingelesene Wert übernommen, wobei vorige überschrieben werden.

### Network
Um sicherzustellen, dass Saltstack nur auf dem internen Netzwerk arbeitet wird das zu verwendende Interface konkret gesetzt.

``/etc/salt/master.d/network.conf``
```yaml
interface: 192.168.33.10
```

### Filesystem
Die Konfiguration des Filesystems bestimmt, aus welchen Quellen States und Pillar-Informationen gelesen werden können. Für die Arbeit mit Git ist es wichtig das Git Backend zu aktivieren, da die hier definierten States direkt aus dem Remoterepository ausgelesen werden.

```yaml
fileserver_backend:
  - roots
  - gitfs

# root directory of local state and ressource files
file_roots:
  base:
    - /srv/salt/states

# root directory of the pillar files
pillar_roots:
  base:
    - /srv/salt/pillar

# periodic restart of the fileserver backend
# neccessary for the GitPython backend to prevent ressource leaks
fileserver_interval: 3600
```

### Git-Remotes
Aus Ordnungsgründen werden die abzurufenden Git Repositories in eine eigene Datei geschrieben. Repositories können auf verschiedene Arten abgerufen werden. Beispiele inklusiver möglicher Authentifikation folgen.

```yaml
gitfs_remotes:
  - https://github.com/repository/url:
    - root: path/containing/salt/stuff
```

#### GitPython Authentifizierung
Gitpython verwendet im Hintergrund die Git Binary des Systems. Der Nutzer, unter welchem Salt läuft, muss den zu verwendenen Private Key in seinem ``.ssh`` Verzeichnis haben und Github muss in den known Hosts sein. Alternativ kann Basic-Auth über HTTPS verwendet werden.

### Verbinden der Systeme
Um die Systeme zu verbinden müssen die Salt Dienste gestartet werden. Da diese bestenfalls auch nach einem Reboot selbst starten sollten wird auch der Autostart aktiviert.

```sh
# Auf dem Master
systemctl enable --now salt-master

# Auf dem Minion
systemctl enable --now salt-minion
```

Anschließen versuchen die Minions sich beim Master anzumelden. Dazu muss dieser die Minon Keys akzeptieren.

```sh
# Anzeigen des Keystores
salt-key

# Akzeptieren eines Keys
salt-key -a [id]
```

### Minion
Für die Minions muss lediglich gesetzt werden, unter welcher Adresse der Master zu finden ist. Wie beim Master werden Konfigurationen unter ``/etc/salt/master.d/`` in ``.conf`` Dateien mit YAML Syntax vorgenommen.

```yaml
master: 192.168.33.10
```

## Saltstates
Saltstates bilden den Kern der Infrastrukturverwaltung durch Saltstack. In ihnen werden mit YAML Syntax Zustände definiert, welche den Servern anschließend individuell zugewiesen werden können. Für eine Allgemeine Zuweisung wird ein Top-State geschrieben, in welchem State-Zuweisungen der Minions vorgenommen werden. Bei einem Highstate (``salt '*' state.apply``) werden alle Minions entsprechend der Zuweisungen aus dem Top-State eingerichtet. States können sich untereinander importieren und hierachisch unterteilt werden, sodass eine modulare Nutzung ermöglicht wird. Das referenzieren der Pfade im Dateisystem beginnt dabei mit den zuvor konfigurierten ``file_roots``. Ein State, welcher nicht direkt als ``.sls`` geschrieben wird, sondern als Verzeichnis angelegt ist, wird in einer im Verzeichnis platzierten ``init.sls`` beschrieben. 

```
/srv/salt/states
├── core.sls
├── httpd
│ ├── files
│ │ ├── apache2.conf
│ │ └── httpd.conf
│ └── init.sls
├── dns
│ ├── files
│ │ ├── bind.conf
│ │ └── named.conf
│ └── init.sls
├── ntp
│ ├── files
│ │ └── ntp.conf
│ ├── init.sls
│ ├── ntp-client.sls
│ └── ntp-server.sls
└── top.sls
```

## Pillar
Der Pillar dient dazu Konfigurationwerte zentral auf dem Master zu speichern und zu verwalten. In States können die Werte aus dem Pillar dann eingesetzt werden, sodass ein Minion bei der Ausführung eines States die gewünschten konkreten Werte übernimmt. Die Strukur des Pillars ist mit den States vergleichbar. Es gibt eine allgemeine Zuweisung mittels 