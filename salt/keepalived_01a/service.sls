keepalived_01a_service:
    service.running:
        - name: {{pillar['keepalived']['service']}}
        - enable: true
        - reload: true
        - watch:
            - file: /etc/keepalived/keepalived.conf