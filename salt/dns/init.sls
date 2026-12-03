include:
  - dns.dns_server
  - dns.recursor

install_powerdns_pkgs:
  pkg.installed:
    - pkgs:
      {% for p in pillar['dns']['pkgs'] %}
      - {{ p }}
      {% endfor %}
