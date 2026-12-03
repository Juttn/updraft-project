keepalived_01a_service:
    service.running:
        - name: keepalived
        - enable: true
        - reload: true
        - watch:
            - file: /etc/keepalived/keepalived_01a.conf