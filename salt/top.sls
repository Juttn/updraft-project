# define state assignments here
base:
  'G@topenv:base':
    - match: compound
    - common

  'G@role:dns':
    - match: compound
    - dns

  'web*':
    - web

testJ:
  'G@topenv:testJ':
    - match: compound
    - common

  'G@role:dns':
    - match: compound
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