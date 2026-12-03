/etc/keepalived/keepalived_01a.conf:
    file.managed:
        - name: /etc/keepalived/keepalived.conf
        - source: salt://keepalived_01a/files/keepalived_01a.conf
        - user: root
        - group: root
        - mode: '0644'
        - check_cmd: keepalived -t -f
        - require:
            - pkg: keepalived_01a_install