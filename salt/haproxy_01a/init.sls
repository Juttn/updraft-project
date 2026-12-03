haproxy_01a_install:
    pkg.installed:
        - name: haproxy

haproxy_01a_config:
    file.managed:
        - name: /etc/haproxy/haproxy.cfg
        - source: salt://haproxy_01a/files/haproxy_01a.cfg
        - template: jinja
        - user: root
        - group: root
        - mode: '0644'
        - check_cmd: haproxy -c -f
        - require:
            - pkg: haproxy_01a_install

haproxy_01a_service:
    service.running:
        - name: haproxy
        - enable: true
        - reload: true
        - watch:
            - file: haproxy_01a_config