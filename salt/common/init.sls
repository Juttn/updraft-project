install_common_pkgs:
  pkg.installed:
    - pkgs:
      {% for p in pillar['common_pkgs'] %}
      - {{ p }}
      {% endfor %}