# define state assignments here
base:
  'G@topenv:base':
    - match: compound
    - common

  'dns*':
    - match: compound
    - dns

  'web*':
    - web

  'balancer01a*':
    - haproxy_01a
    - keepalived_01a

  'balancer01b*':
    - haproxy_01b
    - keepalived_01b

testJ:
  'G@topenv:testJ':
    - match: compound
    - common
    - dns

testL:
  'G@topenv:testL':
    - match: compound
    - common
    - web

testF:
  'G@topenv:testF':
    - match: compound
    - common
    - haproxy_01b
    - keepalived_01b