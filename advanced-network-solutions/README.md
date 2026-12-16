# Advanced Network Solutions — Three-Site Network Design

University case-study portfolio summary based on the submitted Advanced Network Solutions report. The case study concerns a fictional organisation, Fitzwilliam Cybersecurity Consultants, with Cambridge, London and Manchester offices.

## Reported design

- Cisco ISR 4331 routers and Catalyst 2960 switches in Packet Tracer.
- Three-site full-mesh WAN with EIGRP AS 500 and floating static routes.
- VLAN 10 (Sales), VLAN 20 (HR) and VLAN 99 (Management), with router-on-a-stick inter-VLAN routing.
- VLSM addressing within 192.168.0.0/16.
- LACP EtherChannel between switches, DHCP, SSH, port security, NAT/PAT and traffic-filtering ACLs.

These features are described in the report. They have not been independently verified against running device configurations for this portfolio upload. No measured production improvement is claimed.

## Address plan documented in the report

| Site | Sales VLAN 10 | HR VLAN 20 | Management VLAN 99 |
|---|---|---|---|
| Manchester | 192.168.0.0/22 | 192.168.4.0/22 | 192.168.8.0/22 |
| London | 192.168.16.0/23 | 192.168.18.0/23 | 192.168.20.0/23 |
| Cambridge | 192.168.24.0/25 | 192.168.24.128/25 | 192.168.25.0/25 |

## Review findings and limitations

The report includes verification screenshots, but a complete configuration export and repeatable test log are needed to establish actual behaviour. Areas requiring review include:

- Manchester internet blocking: the written ACL description does not establish that internal destinations remain reachable or that every alternate WAN path enforces the policy.
- A TCP `established` ACL checks flags; it is not a stateful firewall and does not track sessions.
- VLANs extended through Layer 2 switches do not inherently require DHCP relay. The description of a helper address pointing to the local router needs review against the actual DHCP setup.
- Four 100 Mbps EtherChannel members provide aggregate capacity across flows; a single flow is not necessarily able to use 400 Mbps.
- Failover timing, availability and performance improvements remain unverified. The routing comparison and legacy SSH configuration should be reviewed before reuse.

## Source-file status

The submitted Word report and Packet Tracer topology were supplied for review. This public folder currently contains a summary only. The Word document includes student identifiers and embedded screenshots. Packet Tracer is unavailable in the review environment, so the binary topology could not be inspected for stored credentials or independently tested and is not published here.

To complete a reproducible portfolio version, inspect the topology in Packet Tracer, remove personal information and replace stored passwords, export device configurations, and record tests of VLAN connectivity, DHCP, routing neighbours, NAT, ACL policy and link failover. No configuration or test result has been invented for this summary.
