apache2:
    pkg.installed:
        - name: {{pillar['apache']['package']}}