powerdns_recursor_running:
  service.running:
    - name: pdns-recursor
    - enable: True
    - require:
      - install_powerdns_pkgs

powerdns_recursor_config:
  file.managed:
    - name: '/etc/powerdns/recursor.conf'
    - user: root
    - group: root
    - mode: 644
    - source: salt://dns/files/recursor.conf.j2
    - template: jinja
    - require:
      - install_powerdns_pkgs
    - watch_in:
      - service: powerdns_recursor_running