/etc/haproxy/haproxy_01a.cfg:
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