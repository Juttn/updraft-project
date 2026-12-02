apache2_service:
    service.running:
        - name: {{pillar['apache']['service']}}
        - enable: true
        - require:
            - pkg: apache2
