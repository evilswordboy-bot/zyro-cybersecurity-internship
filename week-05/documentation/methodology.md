# Privilege Escalation Assessment Methodology

This document outlines the systematic, standards-aligned methodology followed during the Week 5 privilege escalation assessment, adhering to **NIST SP 800-115** and **MITRE ATT&CK for Enterprise**.

---

## 1. Tactical Framework Alignment (MITRE ATT&CK)

The engagement maps to the following tactical techniques under the **Privilege Escalation (TA0004)** tactic:

| Technique ID | Technique Name | Description in Lab Context |
|:---|:---|:---|
| **T1068** | Exploitation for Privilege Escalation | Exploiting local software bugs or outdated kernels to gain root. |
| **T1548.001** | Setuid and Setgid Abuse | Utilizing binaries configured with SUID bits to spawn elevated sub-shells. |
| **T1548.003** | Sudo and Sudo Caching | Leveraging misconfigured `sudoers` privileges (`NOPASSWD`). |
| **T1053.003** | Cron Job Manipulation | Modifying insecurely configured scheduled scripts executed by root. |

---

## 2. Multi-Tier Enumeration Lifecycle

### Phase 1: Environment & Context Baselining
Before executing intrusive tools, establish current user context:
- `id` / `whoami`
- `hostname` / `uname -a`
- `env` (Look for exposed tokens, secrets, or strange PATH variables)

### Phase 2: Automated System Discovery
Execute read-only audit scripts to quickly capture misconfigurations:
- **LinPEAS**: Fast discovery of SUID, capabilities, writable paths, and sudoers flaws.
- **Manual Corroboration**: Never trust automated output alone; manually inspect flags flagged as high-risk.

### Phase 3: Vulnerability Selection & Risk Analysis
Select a viable escalation path that:
1. Operates predictably without causing system instability or kernel panics.
2. Demonstrates clear root cause (permissions vs unpatched code).
3. Directly informs defensive mitigation.

### Phase 4: Controlled Elevation & Verification
Execute the elevation, verify user id (`uid=0`), capture evidence, and immediately verify system integrity.
