# Digital Security — University Security Case Study

Academic report-based portfolio summary for a fictional Mars University network. The supplied Digital Security report considers research systems, student records, departmental access and personally owned devices.

## Scope of the report

| Area | Work described |
|---|---|
| Risk assessment | Identifies segmentation, access-control, BYOD, server-access and availability concerns using confidentiality, integrity and availability as organising concepts |
| Assessment methods | Discusses NIST RMF, ISO 27005, qualitative risk assessment, FAIR and STRIDE threat modelling |
| Cryptographic recommendations | Considers encryption at rest, protected communications, hashing, hardware-backed key management and performance trade-offs |
| Incident response | Develops a hypothetical ransomware scenario involving compromised faculty credentials and research servers |
| Investigation planning | Proposes log review, disk imaging, network-traffic analysis and correlation with threat intelligence |

## Proposed defensive response

The report outlines preparation and detection, isolation of affected systems, eradication and credential recovery, restoration from clean backups, and a post-incident review. These are proposed activities within a case study; no malware was deployed or analysed as part of the supplied evidence.

## Evidence and validation limits

- This is a written analysis, not a deployed security system, completed penetration test, cryptographic implementation or real incident investigation.
- Risk methods are discussed, but the supplied text does not provide a completed numerical FAIR model, a scored risk register or a detailed STRIDE data-flow analysis.
- Recommendations for encryption and key management have not been benchmarked or implemented for this portfolio upload.
- The report's claim that a SHA-256 hash makes files tamper-proof or proves authenticity is overstated. Hash comparison requires a trusted reference; authenticated integrity needs an appropriate authentication mechanism.
- The source alternates between describing an unsegmented and a segmented network. The baseline topology and trust boundaries need clarification before a detailed assessment.
- References need checking before further academic or professional reuse. For example, the item cited as STRIDE refers to an Indian research-funding initiative rather than the cybersecurity threat model; the faculty-communication reference does not substantiate RSA security claims.
- Post-quantum recommendations are recorded as topics discussed in the original report, not as verified current deployment guidance. Standards, compatibility and protocol choices require a separate current review.

## Potential follow-up work

Create an asset inventory, document assumptions and trust boundaries, build a scored risk register, map threats to controls and owners, and run a documented ransomware tabletop exercise. Any practical cryptography or recovery tests should record the environment, procedure and observed results.

## Provenance

Prepared from the supplied university Digital Security report. Student identifiers, original document metadata and embedded materials are excluded from this public summary. The report's recommendations are distinguished from completed practical work; no test results or achievements have been invented.
