include:
  - dns.recursor

install_powerdns_pkgs:
  pkg.install:
    pkgs: pillar['dns']['pkgs']
