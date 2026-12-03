haproxy_01a_service:
    service.running:
        - name: haproxy
        - enable: true
        - reload: true
        - watch:
            - file: /etc/haproxy/haproxy.cfg