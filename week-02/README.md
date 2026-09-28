# Week 2: Vulnerability Assessment & Service Flaw Mapping

## Objectives
- Perform comprehensive service version identification.
- Correlate detected legacy versions with known CVE and NVD entries.
- Map high-severity vulnerabilities across network file sharing, FTP, and remote shells.

## Key Findings
- `vsftpd 2.3.4`: Known malicious backdoor in upstream distribution (CVE-2011-2523).
- `Samba 3.0.20`: Unsanitized input parameter parsing in MS-RPC `samr` (CVE-2007-2447).
- `UnrealIRCd 3.2.8.1`: Trojaned upstream source archive with command execution trigger (CVE-2010-2075).
