{% set dns_network = '172.22.33.0/24' %}
dns:
  pkgs:
    - pdns-server
    - pdns-tools
    - pdns-backend-lmdb
    - pdns-recursor
  
  general:
    - option: 'launch'
      val: 'lmdb'
    - option: 'lmdb-filename'
      val: '/var/lib/powerdns/pdns.lmdb'
    - option: 'lmdb-sync-mode'
      val: 'sync'
    - option: 'lmdb-lightning-stream'
      val: 'no'
    - option: 'zone-cache-refresh-interval'
      val: 0
    - option: 'zone-metadata-cache-ttl'
      val: 0
    - option: 'autosecondary'
      val: 'no'
    - option: 'local-address'
      val: '0.0.0.0'
    - option: 'local-port'
      val: 5300


  primary:
    - option: 'primary' 
      val: 'yes'
    - option: secondary 
      val: 'no'
    # Allow zonetransfers only to these subnets
    - option: 'allow-axfr-ips'
      val: '{{ dns_network }}'
    # Only send AXFR NOTIFY to these IP addresses or netmasks
    - option: 'only-notify' 
      val: '{{ dns_network }}'
    # Start a webserver for monitoring (api=yes also enables the HTTP listener)
    - option: 'webserver' 
      val: 'yes'
    - option: 'webserver-address' 
      val: '{{ grains['ipv4'][1] }}'
    # Webserver/API access is only allowed from these subnets
    - option: 'webserver-allow-from' 
      val: '{{ dns_network }}'
    # Password required for accessing the webserver
    - option: 'webserver-password' 
      val: 'updraftdns'
    # Enable/disable the REST API (including HTTP listener)
    - option: 'api' 
      val: 'yes'
    # Static pre-shared authentication key for access to the REST API
    - option: 'api-key' 
      val: 'superdupermegakey'

  secondary:
    - option: 'primary' 
      val: 'no'
    - option: 'secondary' 
      val: 'yes'
    # Allow AXFR NOTIFY from these IP ranges. If empty, drop all incoming notifies.
    - option: 'allow-notify-from'
      val: '{{ dns_network }}'


recursor:
  zones:
    - zone: updraft.veloc
      forwarders:
        - 127.0.0.1:5300

  zones_recurse:
    - zone: '.'
      forwarders:
        - 1.1.1.1
        - 8.8.8.8