common_pkgs:
  - 'curl'
  - 'gpg'
  - 'tree'

common_aliases:
  # allows sudo to use aliases
  - alias: sudo
    cmd: 'sudo '
  - alias: 'll'
    cmd: 'ls -al'
  - alias: 'lsl'
    cmd: 'ls -l'

common_dns: '1.1.1.1'
common_domain: 'updraft.veloc'