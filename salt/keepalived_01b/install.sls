keepalived_01b_install:
    pkg.installed:
        - name: {{pillar['keepalived']['package']}}