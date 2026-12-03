haproxy_01a_install:
    pkg.installed:
        - name: {{pillar['haproxy']['package']}}