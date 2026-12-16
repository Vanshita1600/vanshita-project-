# Digital & Network Security Forensics — Windows Lab

Academic portfolio summary based on a supplied Digital & Network Security Forensics report. The report documents Windows virtual-machine exercises involving live-system triage, memory capture, virtual disks and file-system examination.

## Reported laboratory work

| Area | Activities and tools described |
|---|---|
| Process triage | PowerShell inspection of a running Command Prompt process, including PID, path and start time |
| Memory acquisition | RAM capture with DumpIt/PSDumpIt, FTK Imager and SHA-256 hashing with Get-FileHash |
| FAT32 and MBR | Creation of a 5 GB VHD, formatting, volume inspection and directory-entry examination using Disk Management, DiskPart and Active@ Disk Editor |
| Imaging and integrity | FTK Imager acquisition and reported matching MD5/SHA-1 verification values |
| NTFS and GPT | A second virtual disk, selective logical acquisition, MFT records, attributes, parent references and timestamp interpretation |
| Network triage | Adapter configuration, connection-to-process mapping, firewall profiles/rules, RDP exposure and SMB shares |

## Commands discussed

The report describes use of `Get-Process`, `Get-FileHash`, `ipconfig /all`, `netstat -ano`, `Get-NetFirewallRule`, `Get-NetFirewallProfile`, `Get-SmbShare` and `Get-SmbShareAccess`. These are recorded as coursework methods, not scripts executed or results independently reproduced for this upload.

## Evidence and interpretation limits

- This portfolio folder contains a report-based summary. Original memory dumps, disk images, network output and embedded screenshots are not published.
- The report states that image hashes matched. The source images and complete hash manifests were not supplied for independent verification.
- Several task introductions repeat acquisition descriptions under different examination activities. A follow-up should link each observation to its exact image, tool output, offset and acquisition step.
- MFT flags need bitwise interpretation: 0x0001 indicates an in-use record and 0x0002 indicates a directory; 0x0003 combines those flags. It does not mean an object is simultaneously a file and directory.
- The NTFS volume-serial discussion describes an eight-byte field but illustrates only four bytes. The complete on-disk value and its display representation need verification.
- Timestamp conclusions require the actual attributes, time zone, copy procedure and system settings. An access-time change should not be assumed solely from a file being read.
- Prefetch execution traces and memory-based process recovery are different evidence sources. The report discusses Volatility, but the supplied text does not establish a completed, reproducible Volatility analysis.

## Reproducible follow-up

Record acquisition times and tool versions, maintain a hash manifest and evidence-handling log, distinguish physical from logical acquisition, and document file-system offsets and command output. Retain original evidence privately and publish only reviewed, redacted laboratory examples.

## Provenance

Prepared from the supplied university ODT report. Student identifiers, signature, host-specific network details and document metadata are excluded. Activities are described as reported coursework; no independent forensic investigation, recovered evidence or additional test result is claimed.
