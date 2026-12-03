keepalived_01b_service:
    service.running:
        - name: keepalived
        - enable: true
        - reload: true
        - watch:
            - file: keepalived_01b_config