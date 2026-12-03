/etc/haproxy/haproxy_01b.cfg:
    file.managed:
        - name: /etc/haproxy/haproxy.cfg
        - source: salt://haproxy_01b/files/haproxy_01b.cfg
        - template: jinja
        - user: root
        - group: root
        - mode: '0644'
        - check_cmd: haproxy -c -f
        - require:
            - pkg: haproxy_01b_install