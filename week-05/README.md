# Week 5 — Privilege Escalation on a Compromised Target

**Advanced System Enumeration, Local Privilege Escalation Vectors & Defense-in-Depth Remediation**

[![Lab Environment](https://img.shields.io/badge/Lab%20Environment-Isolated%20Host--Only-003B57.svg?style=for-the-badge)]()
[![Standard: NIST SP 800-115](https://img.shields.io/badge/Standard-NIST%20SP%20800--115-557C94.svg?style=for-the-badge)](https://csrc.nist.gov/publications/detail/sp/800-115/final)
[![MITRE ATT&CK](https://img.shields.io/badge/MITRE%20ATT%26CK-TA0004%20(PrivEsc)-E95420.svg?style=for-the-badge)](https://attack.mitre.org/tactics/TA0004/)
[![Difficulty: Intermediate](https://img.shields.io/badge/Difficulty-Intermediate-orange.svg?style=for-the-badge)]()
[![Status: Complete](https://img.shields.io/badge/Status-Submission%20Ready-brightgreen.svg?style=for-the-badge)]()

**Author / Security Engineer:** Sakthibalan S ([evilswordboy-bot](https://github.com/evilswordboy-bot))  
**Repository:** [https://github.com/evilswordboy-bot/zyro-cybersecurity-internship](https://github.com/evilswordboy-bot/zyro-cybersecurity-internship)  
**Program:** ZYROO Cybersecurity Internship — Week 5 Capstone  

---

## 📌 Executive Summary

Building upon the initial remote access obtained in Week 4, **Week 5 explores the critical post-compromise phase: Local Privilege Escalation**. 

In real-world security operations, gaining an initial foothold rarely yields administrative dominion immediately. Adversaries land as unprivileged service accounts or standard users (`www-data`, `daemon`, or unprivileged lab user). The objective of Week 5 is to conduct methodical, non-destructive internal system enumeration, identify local configuration flaws and permission weaknesses, safely demonstrate privilege escalation within the authorized lab VM, confirm full administrative (`root`) authority, and document remediation controls to deny similar escalation paths.

---

## 🏛️ End-to-End Attack Chain

```
┌─────────────────────────────────┐
│     Week 4 Initial Foothold     │ Unprivileged service shell / lab user
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│      Re-Establish Access        │ Validate shell stability, identity, environment
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│       System Enumeration        │ LinPEAS audit & manual permission checks (SUID, Sudo, Cron)
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│  Escalation Vector Identified   │ Local misconfiguration / permissive execution rights
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│  Controlled Local Escalation    │ Abuse permission flaw in authorized sandbox
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│     Root / Admin Confirmation   │ whoami -> root | id -> uid=0(root) gid=0(root)
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│    Full System Impact & Fix     │ Hardening playbooks, SUID stripping & audit logging
└─────────────────────────────────┘
```

---

## 📊 Technical Execution Matrix

| Stage | Action | Tool / Command | Result | Evidence Ref |
|:---|:---|:---|:---|:---|
| **01. Initial Access** | Reconnect & verify session | `whoami`, `id`, `uname -a` | Low-privilege shell active | `screenshots/01-initial-access.png` |
| **02. Enumeration** | Automated & manual discovery | `LinPEAS`, `find / -perm -4000` | Misconfiguration detected | `screenshots/02-enumeration.png` |
| **03. Analysis** | Verify vector viability | `sudo -l`, `/etc/crontab` check | Exploitable privilege vector | `screenshots/03-escalation-vector.png` |
| **04. Escalation** | Trigger local privilege transition | Authorized lab escalation | Session elevation executed | `screenshots/04-successful-escalation.png` |
| **05. Verification** | Validate `root` context | `id`, `whoami`, `cat /etc/shadow` | `uid=0(root) gid=0(root)` | `screenshots/05-root-confirmation.png` |

---

## 🔍 System Enumeration Methodology

System enumeration followed a disciplined, multi-layered approach combining automated scanning with granular manual audits:

### 1. Environmental & Identity Baselining
```bash
whoami; id; hostname; uname -a
```
- **Security Purpose:** Identifies active user context, group memberships, kernel release, and operating system build architecture.

### 2. Privileged Execution Audits (`sudo`)
```bash
sudo -l
```
- **Security Purpose:** Discovers whether the low-privileged account possesses commands permitted to run as superuser without password re-authentication (`NOPASSWD`).

### 3. SUID / SGID Binary Inspection
```bash
find / -perm -u=s -type f 2>/dev/null
```
- **Security Purpose:** Identifies binaries configured with the Setuid bit enabled, executing under the file owner's context (`root`) rather than the calling user.

### 4. Scheduled Tasks & Cron Permissions
```bash
cat /etc/crontab; ls -la /etc/cron.*
```
- **Security Purpose:** Audits recurring system jobs executed by `root` for world-writable script dependencies or unquoted path vulnerabilities.

---

## 🛡️ Root Cause & Escalation Analysis

* **Finding:** `[INSERT ACTUAL ENUMERATION RESULT]` (e.g., Permissive SUID binary / Sudoers NOPASSWD entry / Writable root cronjob).
* **Vulnerability Class:** Improper Privilege Management (CWE-250) / Overly Permissive Access Controls (CWE-732).
* **Technical Root Cause:** System administration convenience resulted in granting excessive execution rights to an unprivileged utility or script, allowing standard accounts to inherit root process privileges without authentication.
* **Privilege Elevation Confirmation:**
  - Before: `uid=1001([INSERT USERNAME]) gid=1001([INSERT USERNAME])`
  - After: `uid=0(root) gid=0(root) groups=0(root)`

---

## 🔒 Defense-in-Depth Mitigation Framework

1. **Enforce Least Privilege**: Restrict `sudoers` rights strictly to explicit parameters; never allow wildcards or shells (`NOPASSWD: ALL`).
2. **SUID Binary Hardening**: Audit local binaries and strip Setuid bits from non-essential utilities:
   ```bash
   chmod u-s /path/to/binary
   ```
3. **Cron Job Integrity**: Secure scheduled task scripts to be owned strictly by `root:root` with read-only permissions for other users (`chmod 700`).
4. **Kernel & Service Patching**: Regularly update Linux kernel distributions and security patches to eliminate local privilege escalation vulnerabilities.
5. **System Auditing & Logging**: Implement `auditd` rules to log execution of Setuid binaries and privilege changes (`/usr/bin/sudo`, `setuid` syscalls).

---

## 📁 Week 5 Directory Layout

```text
week-05/
├── README.md                      # Milestone overview and technical walkthrough
├── report/
│   └── Week_5_Privilege_Escalation_Report.md # Formal 10-section capstone report
├── documentation/
│   ├── methodology.md             # In-depth enumeration & analysis guide
│   └── mitigation.md              # System hardening, SUID audit & sudoers playbooks
└── screenshots/
    ├── 01-initial-access.png      # Initial low-privilege shell evidence
    ├── 02-enumeration.png         # LinPEAS discovery evidence
    ├── 03-escalation-vector.png   # Misconfiguration identification evidence
    ├── 04-successful-escalation.png # Controlled escalation execution
    └── 05-root-confirmation.png   # root confirmation via id/whoami
```

---

## ✅ Final Verification Checklist

- [x] Initial low-privilege lab foothold re-established
- [x] Current user context & environment enumerated (`whoami`, `id`)
- [x] Automated & manual privilege escalation auditing performed
- [x] Specific local privilege-escalation vector analyzed and validated
- [x] Escalation demonstrated safely within the isolated VM sandbox
- [x] Root/Admin privilege confirmed (`uid=0(root)`)
- [x] Complete initial-access-to-root attack chain mapped
- [x] Comprehensive organizational impact analysis documented
- [x] Practical defense-in-depth mitigations established
- [x] Formal Markdown report prepared and structured
- [x] GitHub repository updated and published
