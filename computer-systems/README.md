# Computer Systems — Guided Networking Logbook

Portfolio summary of a university Computer Systems logbook. The source combines supplied worksheet instructions with student answers, addressing tables, configuration notes and embedded screenshots. This summary describes the work's scope without treating all template content as completed work.

## Topics covered

- Decimal, binary and hexadecimal number systems, RGB colour representation and storage-size calculations.
- Logic-gate and truth-table exercises listed in the workbook.
- Introductory Packet Tracer topology construction, host addressing, DHCP, gateways and static routing.
- IPv4 network, broadcast and usable-host calculations.
- Fixed-length subnetting and VLSM planning for LANs and a router-to-router link.
- Router interface, switch management SVI and static-route configuration notes.

## Student response documented

The logbook describes diagnosing failed communication between two PCs by configuring a missing default gateway. It also contains IPv4 calculation answers, VLSM tables, host addressing and router/switch command notes. These are recorded coursework responses, not independently reproduced network tests.

## Addressing review

The VLSM device table uses two /27 LANs, two /28 LANs and a /30 WAN within 172.31.103.0/24. Several summary-table CIDR labels conflict with their dotted masks and broadcast addresses. The intended allocation inferred from the device table is:

| Segment | Network | Usable range | Broadcast |
|---|---|---|---|
| LAN 1 | 172.31.103.0/27 | 172.31.103.1–30 | 172.31.103.31 |
| LAN 2 | 172.31.103.32/27 | 172.31.103.33–62 | 172.31.103.63 |
| LAN 3 | 172.31.103.64/28 | 172.31.103.65–78 | 172.31.103.79 |
| LAN 4 | 172.31.103.80/28 | 172.31.103.81–94 | 172.31.103.95 |
| WAN | 172.31.103.96/30 | 172.31.103.97–98 | 172.31.103.99 |

This table is a portfolio review clarification, not evidence of a corrected or tested original configuration. Infrastructure addresses must be counted when interpreting endpoint capacity requirements.

Other examples needing correction include:

- With a /29 mask, 192.168.1.18 belongs to 192.168.1.16/29, while 192.168.1.27 belongs to 192.168.1.24/29. They are not in the same subnet. The highest usable address in the first subnet is .22; .23 is its broadcast address.
- The router command notes contain a mistyped mask, `255.255.225.224`, and some commands share lines. They require cleanup before use as device configuration.
- The fixed-subnet exercise mixes different base networks and prefix assumptions. A consistent source network is needed before validating the allocation.

## Evidence limits and provenance

No Packet Tracer topology or running-configuration export accompanied this upload. Embedded screenshots have not been independently validated, and no live simulation was run. The original worksheet, marking rubrics, student identifiers, employability-account material and screenshots are excluded from the public folder.

This entry summarises guided coursework; it does not claim an independently designed production network or completion of every listed exercise.
