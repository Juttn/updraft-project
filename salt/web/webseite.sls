/var/www/html/index.html:
    file.managed:
        - source: salt://web/html/web-html.html
        - template: jinja
        - user: root
        - group: root
        - mode: '0644'
        