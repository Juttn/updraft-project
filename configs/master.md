# Salt-master configuration files

Fileserver configuration ``/etc/salt/master.d/fileserver.conf``
```yaml
fileserver_backend:
  - gitfs

gitfs_base: main

gitfs_remotes:
  - git@github.com:Juttn/updraft-project.git:
    - root: salt
```

Pillar configuration ``/etc/salt/master.d/pillar.conf``
```yaml
ext_pillar:
  - git:
    - main git@github.com:Juttn/updraft-project.git:
      - env: base
      - root: pillar
```

Pillar configuration ``/etc/salt/master.d/user.conf``
```yaml
user: root
```
