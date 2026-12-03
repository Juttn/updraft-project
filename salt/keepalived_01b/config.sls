keepalived_01b_config:
    file.managed:
        - name: /etc/keepalived/keepalived.conf
        - source: salt://keepalived_01b/files/keepalived_01b.conf
        - user: root
        - group: root
        - mode: '0644'
        - check_cmd: keepalived -t -f
        - require:
            - pkg: keepalived_01b_install