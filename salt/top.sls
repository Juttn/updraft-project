# define state assignments here
base:
  'G@topenv:base':
    - match: compound
    - common

  'web*':
    - web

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