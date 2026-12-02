apache2:
    service.running:
        - name: {{pillar['apache']['service']}}
        - enable: true
        - require:
            - pkg: apache2
