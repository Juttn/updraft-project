install_common_pkgs:
  pkg.installed:
    - pkgs:
      {% for p in salt['pillar.get']('common_pkgs', '[]') %}
      - {{ p }}
      {% endfor %}