# Salt-master configuration files

Fileserver configuration ``/etc/salt/master.d/fileserver.conf``
```yaml
fileserver_backend:
  - gitfs

gitfs_base: main

gitfs_remotes:
  - git@github.com:Juttn/updraft-project.git:
    - root: salt
    - saltenv:
      - base: 
        - ref: main
      - testL: 
        - ref:  edit-L
      - testF: 
        - ref:  edit-F
      - testJ: 
        - ref:  edit-J
```

Pillar configuration ``/etc/salt/master.d/pillar.conf``
```yaml
ext_pillar:
  - git:
    - main git@github.com:Juttn/updraft-project.git:
      - env: base
      - root: pillar
    - edit-L git@github.com:Juttn/updraft-project.git:
      - env: testL
      - root: pillar
    - edit-F git@github.com:Juttn/updraft-project.git:
      - env: testF
      - root: pillar
    - edit-J git@github.com:Juttn/updraft-project.git:
      - env: testJ
      - root: pillar
```

Pillar configuration ``/etc/salt/master.d/user.conf``
```yaml
user: root
```
