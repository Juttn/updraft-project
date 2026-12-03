haproxy_01b_service:
    service.running:
        - name: haproxy
        - enable: true
        - reload: true
        - watch:
            - file: haproxy_01b_config