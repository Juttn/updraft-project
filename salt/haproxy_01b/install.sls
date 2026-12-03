haproxy_01b_install:
    pkg.installed:
        - name: {{pillar['haproxy']['package']}}