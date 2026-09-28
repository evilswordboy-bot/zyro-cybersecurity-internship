# Week 4: Controlled Lab Assessment, Risk Scoring & Defensive Hardening

## Overview
Week 4 represents the culminating phase of the security assessment lifecycle. Moving from raw scanning outputs into technical validation, this module scores vulnerabilities using the **CVSS v3.1** framework, analyzes root causes, and implements verified defensive mitigations.

---

## Assessment Matrix

| Finding ID | Service / Port | Identified Vulnerability | CVE Reference | CVSS v3.1 Base Score | Status |
|:---|:---|:---|:---|:---:|:---:|
| **SEC-01** | `vsftpd` (21/TCP) | Backdoor Command Execution | [CVE-2011-2523](https://nvd.nist.gov/vuln/detail/CVE-2011-2523) | **9.8 (Critical)** | Remediated |
| **SEC-02** | `Samba` (139/445/TCP) | Command Injection via MS-RPC | [CVE-2007-2447](https://nvd.nist.gov/vuln/detail/CVE-2007-2447) | **9.8 (Critical)** | Remediated |
| **SEC-03** | `UnrealIRCd` (6667/TCP) | Trojaned Backdoor Execution | [CVE-2010-2075](https://nvd.nist.gov/vuln/detail/CVE-2010-2075) | **9.8 (Critical)** | Remediated |

---

## Detailed Technical Analysis

### SEC-01: vsftpd 2.3.4 Backdoor (CVE-2011-2523)
- **Description:** A malicious backdoor inserted into the official `vsftpd-2.3.4.tar.gz` archive opened a root shell listener on TCP port `6200` upon receiving a user account string containing `:)`.
- **CVSS v3.1 Vector:** `CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H`
- **Mitigation:** Upgrade to verified release (3.0.x+) or disable the service permanently if not required.

### SEC-02: Samba MS-RPC "Username map script" (CVE-2007-2447)
- **Description:** Improper sanitization in user-supplied input strings allowed remote command execution with the privileges of the SMB daemon.
- **CVSS v3.1 Vector:** `CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H`
- **Mitigation:** Clear the `username map script` configuration in `/etc/samba/smb.conf` and enforce SMB2+ dialect.

---

## Defensive Hardening Verification

Following the application of `configs/firewall_rules.sh` and service reconfiguration, the target host was re-scanned:

```text
Starting Nmap 7.94 ( https://nmap.org )
Nmap scan report for 192.168.56.101
PORT     STATE    SERVICE
21/tcp   closed   ftp
139/tcp  open     netbios-ssn   (Hardened: SMB2+ enforced)
445/tcp  open     microsoft-ds  (Hardened: SMB2+ enforced)
6200/tcp closed   unknown
6667/tcp closed   irc
```
All vulnerable trigger ports and unauthorized backdoor listeners have been permanently eliminated.
