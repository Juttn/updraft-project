dns:
  pkgs:
    - pdns-server
    - pdns-tools
    - pdns-backend-lmdb
    - pdns-recursor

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