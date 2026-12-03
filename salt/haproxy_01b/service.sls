haproxy_01b_service:
    service.running:
        - name: {{pillar['haproxy']['service']}}
        - enable: true
        - reload: true
        - watch:
            - file: /etc/haproxy/haproxy.cfg