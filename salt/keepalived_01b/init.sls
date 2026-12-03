keepalived_01b_install:
    pkg.installed:
        - name: keepalived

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

set_ip_nonlocal_bind:
    sysctl.present:
        - name: net.ipv4.ip_nonlocal_bind
        - value: 1

keepalived_01b_service:
    service.running:
        - name: keepalived
        - enable: true
        - reload: true
        - watch:
            - file: keepalived_01b_config