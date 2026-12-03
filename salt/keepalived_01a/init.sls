include:
    - keepalived_01a.install
    - keepalived_01a.service
    - keepalived_01a.config

set_ip_nonlocal_bind:
    sysctl.present:
        - name: net.ipv4.ip_nonlocal_bind
        - value: 1