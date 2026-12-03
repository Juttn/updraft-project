# define pillar assingments here
base:
  'G@topenv:base':
    - match: compound
    - common

  'web*':
    - webserver

testJ:
  'G@topenv:testJ':
    - match: compound
    - common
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