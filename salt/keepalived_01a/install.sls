keepalived_01a_install:
    pkg.installed:
        - name: {{pillar['keepalived']['package']}}