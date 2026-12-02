apache2:
    service.running:
        - name: {{pillar[apache[package]]}}
        - enable: true
        - require:
            - pkg: apache2
