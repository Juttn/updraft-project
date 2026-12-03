include:
  - dns.recursor

install_powerdns_pkgs:
  pkg.install:
    - pkgs:
      {% for p in pillar['dns']['pkgs'] %}
      - {{ p }}
      {% endfor %}
