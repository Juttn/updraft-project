# define pillar assingments here
base:
  'G@topenv:base':
    - match: compound
    - common

  'G@role:dns and G@topenv:base':
    - match: compound
    - dns

  'web*':
    - webserver

testJ:
  'G@topenv:testJ':
    - match: compound
    - common

  'G@role:dns and G@topenv:testJ':
    - match: compound
    - dns

testL:
  'G@topenv:testL':
    - match: compound
    - common
    - webserver

testF:
  'G@topenv:testF':
    - match: compound
    - common