include:
    - keepalived_01b.install
    - keepalived_01b.service
    - keepalived_01b.config

set_ip_nonlocal_bind:
    sysctl.present:
        - name: net.ipv4.ip_nonlocal_bind
        - value: 1