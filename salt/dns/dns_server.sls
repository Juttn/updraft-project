powerdns_server_running:
  service.running:
    - name: pdns
    - enable: True
    - require:
      - install_powerdns_pkgs

powerdns_config:
  file.managed:
    - name: '/etc/powerdns/pdns.conf'
    - user: root
    - group: root
    - mode: 644
    - source: salt://dns/files/pdns.conf.j2
    - template: jinja
    - require:
      - install_powerdns_pkgs
    - watch_in:
      - service: powerdns_server_running