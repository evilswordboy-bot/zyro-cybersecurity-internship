# 🛡️ Cybersecurity Engineering & Penetration Testing Portfolio (ZYROO 8-Week Track)

> **End-to-End Network Reconnaissance, Vulnerability Assessment, Web/API Security, Privilege Escalation & Defensive Hardening**  
> **Author / Security Engineer:** Sakthibalan S ([evilswordboy-bot](https://github.com/evilswordboy-bot))

[![Environment: Kali Linux](https://img.shields.io/badge/Environment-Kali%20Linux-557C94.svg?style=for-the-badge&logo=kalilinux)](https://www.kali.org/)
[![Targets: Metasploitable2 & Juice Shop](https://img.shields.io/badge/Targets-Metasploitable2%20%7C%20Juice%20Shop-E95420.svg?style=for-the-badge)]()
[![Standards: PTES | NIST SP 800-115 | OWASP](https://img.shields.io/badge/Standards-PTES%20%7C%20NIST%20%7C%20OWASP-003B57.svg?style=for-the-badge)](https://csrc.nist.gov/publications/detail/sp/800-115/final)
[![Scoring: CVSS v3.1](https://img.shields.io/badge/Scoring-CVSS%20v3.1-orange.svg?style=for-the-badge)](https://www.first.org/cvss/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

**🌐 Public GitHub Repository:** **[https://github.com/evilswordboy-bot/zyro-cybersecurity-internship](https://github.com/evilswordboy-bot/zyro-cybersecurity-internship)**

---

## 🗺️ Complete 8-Week Internship Track

| Week | Module / Focus Area | Key Deliverables & Technical Scope | Direct Link |
|:---|:---|:---|:---|
| **Week 01** | Lab Setup & Reconnaissance Baseline | Isolated host-only lab architecture, Nmap host discovery & port baseline (`192.168.56.101`) | [`week-01/`](./week-01/README.md) |
| **Week 02** | Vulnerability Assessment & CVE Mapping | Service version enumeration and CVE correlation (`vsftpd`, `Samba`, `UnrealIRCd`) | [`week-02/`](./week-02/README.md) |
| **Week 03** | Traffic Analysis & IDS Baseline | Wireshark inspection of unencrypted protocols (`FTP`, `Telnet`, `HTTP`) & anomaly baselines | [`week-03/`](./week-03/README.md) |
| **Week 04** | Controlled Validation & Hardening | CVSS v3.1 scoring (`9.8 Critical`), host firewall rules, hardened Samba config & re-scan verification | [`week-04/`](./week-04/README.md) |
| **Week 05** | Privilege Escalation & Host Hardening | System enumeration (`LinPEAS`), CWE-250/CWE-732 escalation analysis, SUID/sudo/cron hardening & 10-section report | [`week-05/`](./week-05/README.md) |
| **Week 06** | OWASP Juice Shop Web & API Security | Broken Access Control (`A01`), IDOR/BOLA (`API1`), Client-Side/JWT weaknesses (`A07`), mitigation playbook & PDF report | [`week-06/`](./week-06/README.md) |
| **Weeks 07–08** | **Capstone Penetration Test & Remediation** | Full-scope engagement report (PDF + MD), consolidated Network+Web matrix, attack-chain impact, applied fix & roadmap | [`week-07-08/`](./week-07-08/README.md) |

---

## 📑 Repository Structure

```text
zyro-cybersecurity-internship/
│
├── week-01/                     # Network Reconnaissance & Port Enumeration Baseline
├── week-02/                     # Vulnerability Assessment & Service Flaw Mapping
├── week-03/                     # Traffic Analysis & Intrusion Detection Baseline
├── week-04/                     # Controlled Lab Assessment, CVSS v3.1 & Defensive Hardening
│   ├── configs/                 # Hardened Samba & host firewall scripts
│   ├── docs/                    # Technical audit report
│   └── evidence/                # Nmap baseline & post-hardening verification scans
├── week-05/                     # Local Privilege Escalation & Host Hardening
│   ├── documentation/           # NIST/MITRE methodology & hardening playbooks
│   ├── report/                  # Formal 10-section privilege escalation report
│   └── screenshots/             # Evidence gallery manifest
├── week-06/                     # OWASP Juice Shop Web & API Security Assessment
│   ├── documentation/           # OWASP WSTG methodology & Express/JWT remediation playbook
│   ├── report/                  # Markdown & compiled PDF assessment reports
│   └── screenshots/             # Evidence gallery manifest
├── week-07-08/                  # Capstone Penetration Test, Remediation & Final Report
│   ├── documentation/           # Engagement scope, RoE & prioritized remediation roadmap
│   ├── remediation/             # Applied fix & Before/After verification record
│   ├── report/                  # Executive + Technical Capstone Pentest Report (MD & PDF)
│   └── screenshots/             # Capstone evidence manifest
├── .gitignore                   # Standard security lab & temporary log exclusions
└── README.md                    # Portfolio landing page (this document)
```

---

## 🚀 Lab Architecture & Network Topology

All activities were conducted strictly within an isolated, host-only virtualization subnet (`192.168.56.0/24`) and local sandbox container environment with zero exposure to external or production networks:

```text
       ┌────────────────────────────────────────────────────────┐
       │             Host-Only Private Virtual Network          │
       │                   Subnet: 192.168.56.0/24              │
       └───────────────────────────┬────────────────────────────┘
                                   │
         ┌─────────────────────────┴─────────────────────────┐
         │                                                   │
         ▼                                                   ▼
┌─────────────────────────────────┐         ┌─────────────────────────────────┐
│        Security Station         │         │        Isolated Targets         │
│       OS: Kali Linux 2024       │ ◄=====> │ • Metasploitable2 (.101 /24)    │
│     IP: 192.168.56.102 /24      │         │ • OWASP Juice Shop (:3000)      │
│                                 │         │                                 │
│ • Nmap / Wireshark / ZAP        │         │ • Legacy Network Services       │
│ • Metasploit / LinPEAS          │         │ • Modern SPA & REST APIs        │
└─────────────────────────────────┘         └─────────────────────────────────┘
```

---

## 📊 Consolidated Capstone Findings Matrix

| ID | Asset | Finding | Reference | Severity | Remediation Status |
|:---|:---|:---|:---|:---:|:---|
| **CAP-01** | `192.168.56.101` (`21/TCP`) | `vsftpd 2.3.4` Backdoor Command Execution | [CVE-2011-2523](https://nvd.nist.gov/vuln/detail/CVE-2011-2523) | **Critical** | Verified Closed (`week-04/evidence/`) |
| **CAP-02** | `192.168.56.101` (`139,445/TCP`) | `Samba 3.0.20` Command Injection via MS-RPC | [CVE-2007-2447](https://nvd.nist.gov/vuln/detail/CVE-2007-2447) | **Critical** | Hardened SMB2+ (`week-04/configs/`) |
| **CAP-03** | `192.168.56.101` (`6667/TCP`) | `UnrealIRCd 3.2.8.1` Trojaned Backdoor | [CVE-2010-2075](https://nvd.nist.gov/vuln/detail/CVE-2010-2075) | **Critical** | Verified Closed (`week-04/evidence/`) |
| **CAP-04** | `192.168.56.101` (Host OS) | Local Privilege Escalation Misconfiguration | CWE-250 / CWE-732 | **High** | Hardening Playbook (`week-05/`) |
| **CAP-05** | OWASP Juice Shop | Broken Access Control (Missing Server RBAC) | OWASP A01:2021 / CWE-284 | **High** | Remediation Playbook (`week-06/`) |
| **CAP-06** | OWASP Juice Shop | Insecure Direct Object Reference (IDOR) | OWASP API1:2023 / CWE-639 | **High** | Remediation Playbook (`week-06/`) |
| **CAP-07** | OWASP Juice Shop | Client-Side Trust & JWT Weaknesses | OWASP A07:2021 / CWE-602, CWE-347 | **High** | Remediation Playbook (`week-06/`) |

---

## 📜 Compliance & Ethics Statement

All security assessments, validations, and defensive hardening exercises in this repository were conducted strictly inside authorized, private, non-routable laboratory environments in accordance with ethical cybersecurity standards. No external, public, or unauthorized systems were tested.
