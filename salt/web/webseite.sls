/var/www/html/index.html:
    file.managed:
        - source: salt://apache/files/web-html.html
        - template: jinja
        - user: root
        - group: root
        - mode: '0644'
        