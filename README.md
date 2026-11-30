# updraft-project

Code base, documentation, and knowledge base of project Updraft.

This project serves as a proof of concept for developing and planning the implementation of a highly available, centrally configured infrastructure, as well as for acquiring the necessary foundational knowledge.

## Network plan
Network: 172.22.33.0/24

DHCP-Pool: 172.22.33.200-249

Gateway: 172.22.33.254

| Device | Address |
|---|---|
| saltmaster | 172.22.33.1 |
| pve01 | 172.22.33.2 |
| pve02 | 172.22.33.2 |
| dns01 | 172.22.33.10 |
| dns02 | 172.22.33.11 |
| balancerEXT | 172.22.33.20 |
| balancer01a | 172.22.33.21 |
| balancer01b | 172.22.33.22 |
| web01 | 172.22.33.25 |
| web02 | 172.22.33.26 |
| web03 | 172.22.33.27 |
