keepalived_01a_service:
    service.running:
        - name: keepalived
        - enable: true
        - reload: true
        - watch:
            - file: keepalived_01a_config