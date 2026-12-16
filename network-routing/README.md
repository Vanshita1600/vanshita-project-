# Network Routing — FinTec Four-Site Design

Portfolio summary of an individual university Network Routing report supplied by Vanshita Talreja. FinTec Inc. is the organisation in the academic case study, covering London, Leeds, Liverpool and Leicester.

## Design described in the report

- London as the central internet gateway, with backup inter-site links.
- Finance (VLAN 30), Executive (VLAN 40) and Employees (VLAN 50) segmentation.
- Layer 3 switch SVIs for inter-VLAN routing and Layer 2 access switching.
- OSPF dynamic routing, proposed equal-cost paths and backup static routing.
- Site-based DHCP services, ACL traffic restrictions and SSH management access.
- Address allocation from the private 192.168.0.0/16 range.

## Reported address plan

| Site | VLAN 30 | VLAN 40 | VLAN 50 | Usable addresses per subnet |
|---|---|---|---|---|
| London | 192.168.10.0/23 | 192.168.12.0/23 | 192.168.14.0/23 | 510 |
| Leeds | 192.168.20.0/24 | 192.168.21.0/24 | 192.168.22.0/24 | 254 |
| Liverpool | 192.168.30.0/23 | 192.168.32.0/23 | 192.168.34.0/23 | 510 |
| Leicester | 192.168.40.0/23 | 192.168.42.0/23 | 192.168.44.0/23 | 510 |

The site host requirements in the report are London 1,500, Leeds 500, Liverpool 900 and Leicester 1,200. Although the combined subnet capacity covers these totals, departmental demand and infrastructure reservations must also be checked; site totals alone do not validate each VLAN's capacity.

## Review findings

This upload is a report-based summary, not a verified configuration package. The original examples need correction before use:

- The ACL example `deny ip any 0.0.0.0 255.255.255.255` matches every destination. Placed before `permit ip any any`, it blocks all matching IP traffic rather than selectively denying internet access. Interface direction and internal-destination exceptions require review.
- The text claims SHA-256 protection but illustrates `enable secret 5`, which does not substantiate that claim. The partial credential example has been omitted from this portfolio summary.
- The backup default route contains an unresolved ISP gateway placeholder. A default route alone is not evidence of backup routes for internal OSPF destinations; fallback requires explicit failure tests.
- Several switch configuration commands are merged onto the same lines in the document. A device configuration export is needed to establish valid command order, interface assignment, trunks and Layer 3 routing.
- With DHCP on routers and VLAN gateways on Layer 3 switches, the DHCP server reachability and any required relay configuration need checking.
- Regulatory compliance, resilience and congestion reduction are asserted in the report, but are not established by the supplied document alone. Its references have not been independently verified and are not reproduced as validated sources here.

## Validation status

The report states that Packet Tracer tests used `show vlan brief`, `show ip route`, client `ipconfig`, ping, traceroute, browser access, SSH and Telnet attempts. These are reported results; they were not rerun or independently confirmed for this upload. No Packet Tracer file or complete device configuration was supplied with this report.

A reproducible follow-up should include sanitized device configurations and a test matrix covering DHCP in each VLAN, inter-VLAN policy, OSPF neighbours and routes, normal and failed WAN paths, London internet access, restrictions at other sites, and management access.

## Provenance

Prepared from the submitted Network Routing Word report. Student identifiers, document metadata and embedded material are excluded. This README summarises the reported design and records review findings; it does not claim to implement or repair the network.
