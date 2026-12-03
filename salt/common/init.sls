install_common_pkgs:
  pkg.installed:
    - pkgs:
      {% for p in pillar['common_pkgs'] %}
      - {{ p }}
      {% endfor %}

append_global_aliases:
  file.blockreplace:
    - name: '/etc/bash.bashrc'
    - marker_start: '### SALTSTACK MANAGED ALIAS BLOCK ###'
    - marker_end: '### END OF BLOCK ###'
    - template: jinja
    - content: |
        {% for a in pillar['common_aliases'] -%}
        alias {{ a.alias }}='{{ a.cmd }}'
        {% endfor %}
    - append_if_not_found: True

motd_saltstack_banner:
  file.managed:
    - name: '/etc/update-motd.d/01-saltbanner'
    - user: root
    - group: root
    - mode: 755
    - source: salt://common/files/01-saltbanner.j2
    - template: jinja