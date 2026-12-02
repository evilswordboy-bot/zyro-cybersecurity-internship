# 🛡️ Cybersecurity Engineering & Threat Analysis Portfolio

> **Production-Grade Vulnerability Assessment, Network Defense & Hardening Platform**  
> **Author / Security Engineer:** Sakthibalan S (`evilswordboy-bot`)

[![Environment: Kali Linux](https://img.shields.io/badge/Environment-Kali%20Linux-557C94.svg?style=for-the-badge&logo=kalilinux)](https://www.kali.org/)
[![Lab Target: Metasploitable2](https://img.shields.io/badge/Lab%20Target-Metasploitable2-E95420.svg?style=for-the-badge)]()
[![Standard: NIST SP 800-115](https://img.shields.io/badge/Standard-NIST%20SP%20800--115-003B57.svg?style=for-the-badge)](https://csrc.nist.gov/publications/detail/sp/800-115/final)
[![Scoring: CVSS v3.1](https://img.shields.io/badge/Scoring-CVSS%20v3.1-orange.svg?style=for-the-badge)](https://www.first.org/cvss/)
[![Auditing: Nmap & OpenVAS](https://img.shields.io/badge/Audit-Nmap%20%7C%20OpenVAS-brightgreen.svg?style=for-the-badge)]()
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

**🌐 Public GitHub Repository:** **[https://github.com/evilswordboy-bot/zyro-cybersecurity-internship](https://github.com/evilswordboy-bot/zyro-cybersecurity-internship)**

---

## 📑 Repository Structure

This repository is structured into modular weekly engineering milestones:

```
zyro-cybersecurity-internship/
│
├── week-01/                     # Week 1: Network Reconnaissance & Port Enumeration Baseline
│   └── README.md                # Nmap discovery, host-only architecture & service mapping
│
├── week-02/                     # Week 2: Vulnerability Assessment & Flaw Identification
│   └── README.md                # Vulnerability scanning, service banner analysis & CVE mapping
│
├── week-03/                     # Week 3: Traffic Analysis & Intrusion Detection Baseline
│   └── README.md                # Wireshark inspection, packet analysis & IDS signature checks
│
├── week-04/                     # Week 4: Controlled Lab Assessment & Defensive Hardening
│   ├── README.md                # Technical report, CVSS v3.1 risk matrix & playbooks
│   ├── docs/                    # Technical audit report
│   ├── configs/                 # Hardened Samba & firewall configs
│   └── evidence/                # Nmap baseline & verification scans
│
├── week-05/                     # Week 5: Local Privilege Escalation & Host Hardening
│   ├── README.md                # Full technical report, attack chain, and playbooks
│   ├── report/                  # 10-page formal penetration testing report
│   ├── documentation/           # Methodology (NIST/MITRE) & Mitigation guides
│   └── screenshots/             # Structured evidence gallery
│
├── week-06/                     # Week 6: OWASP Juice Shop Web & API Security Assessment (Active Milestone)
│   ├── README.md                # Assessment overview, scope & verification checklist
│   ├── report/                  # Formal Markdown & PDF assessment reports
│   ├── documentation/           # OWASP WSTG methodology & developer mitigation playbook
│   └── screenshots/             # Evidence gallery manifest & capture slots
│
├── .gitignore                   # Standard security lab & temporary log exclusions
└── README.md                    # Root overview (this document)
```

---

## 🌟 Week 04: Controlled Lab Assessment & Defensive Hardening (Active Milestone)

Week 4 transitions from automated vulnerability scanning into **controlled technical risk validation, CVSS v3.1 mathematical scoring, forensic impact analysis, and defensible system hardening**:

### Key Highlights:
- **CVSS v3.1 Risk Scoring Matrix**: Calculated base metrics across Confidentiality, Integrity, and Availability.
- **Root Cause & Mechanism Analysis**: Technical breakdown of legacy service vulnerabilities (CVE-2011-2523, CVE-2007-2447, CVE-2010-2075).
- **Defensive Hardening Playbooks**: Service decommissioning, configuration hardening (Samba, FTP), and strict host-based firewall policies.
- **Post-Remediation Verification**: Re-scan audit proving closed attack vectors and verified service isolation.

---

## 🚀 Lab Architecture & Network Topology

All activities were executed within an isolated, host-only virtualization subnet to guarantee zero exposure to external or production networks:

```
       ┌────────────────────────────────────────────────────────┐
       │             Host-Only Private Virtual Network          │
       │                   Subnet: 192.168.56.0/24              │
       └───────────────────────────┬────────────────────────────┘
                                   │
         ┌─────────────────────────┴─────────────────────────┐
         │                                                   │
         ▼                                                   ▼
┌─────────────────────────────────┐         ┌─────────────────────────────────┐
│        Security Station         │         │         Target VM Node          │
│       OS: Kali Linux 2024       │ ◄=====> │       OS: Metasploitable 2      │
│     IP: 192.168.56.102 /24      │         │     IP: 192.168.56.101 /24      │
│                                 │         │                                 │
│ • Vulnerability Scanners        │         │ • vsftpd v2.3.4 (Port 21)       │
│ • Assessment Framework          │         │ • Samba 3.0.20 (Ports 139/445)  │
│ • Verification Tooling          │         │ • UnrealIRCd 3.2.8.1 (Port 6667)│
└─────────────────────────────────┘         └─────────────────────────────────┘
```

---

## 📊 Summary Assessment Matrix

| ID | Service / Port | Identified Flaw | CVE / Ref | CVSS v3.1 Vector | Base Score | Status |
|:---|:---|:---|:---|:---|:---:|:---:|
| **SEC-01** | `vsftpd` (21/TCP) | Backdoor Command Execution | [CVE-2011-2523](https://nvd.nist.gov/vuln/detail/CVE-2011-2523) | `AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H` | **9.8** | **Remediated** |
| **SEC-02** | `Samba` (139, 445/TCP) | Command Injection via MS-RPC | [CVE-2007-2447](https://nvd.nist.gov/vuln/detail/CVE-2007-2447) | `AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H` | **9.8** | **Remediated** |
| **SEC-03** | `UnrealIRCd` (6667/TCP) | Trojaned Backdoor Execution | [CVE-2010-2075](https://nvd.nist.gov/vuln/detail/CVE-2010-2075) | `AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H` | **9.8** | **Remediated** |

---

## 🛡️ Defensive Hardening Scripts

- **Firewall Rules**: `week-04/configs/firewall_rules.sh`
- **Hardened Samba Configuration**: `week-04/configs/hardened_smb.conf`
- **Technical Audit Report**: `week-04/docs/Technical_Audit_Report.md`

---

## 📜 Compliance & Ethics Statement

This project was conducted exclusively inside an authorized, private, non-routable lab environment in compliance with academic and professional ethical standards. No external, production, or unapproved targets were accessed.

---

## 🌟 Week 05: Local Privilege Escalation & Host Hardening (Active Milestone)

Week 5 moves into post-compromise system analysis, investigating how initial unprivileged access can lead to complete administrative compromise through local configuration flaws:

### Key Highlights:
- **System Enumeration**: Automated LinPEAS assessment and granular manual audits (SUID, sudoers, cron permissions).
- **Escalation Path Analysis**: Technical root-cause evaluation (CWE-250 / CWE-732) and verification.
- **Root Confirmation**: Mathematical proof of privilege transition to `uid=0(root)`.
- **Defense-in-Depth Playbook**: SUID permission auditing, sudoers hardening, cron script integrity, and `auditd` logging rules.
- **Formal 10-Section Capstone Report**: Structured penetration testing documentation located in `week-05/report/`.

---

## 🌟 Week 06: OWASP Juice Shop Web & API Security Assessment (Active Milestone)

Week 6 shifts back to modern web application and REST API security using the **OWASP Juice Shop** target provisioned in Week 1, aligned with the **OWASP Web Security Testing Guide (WSTG v4.2)**:

### Key Highlights:
- **Broken Access Control (A01:2021 / CWE-284, CWE-862)**: Server-side authorization gap analysis and RBAC enforcement remediation.
- **Insecure Direct Object References / IDOR (API1:2023 / CWE-639)**: Horizontal object-level isolation analysis, ownership-scoped database query patterns, and UUIDv4 defense-in-depth.
- **Client-Side Trust & JWT Weaknesses (A07:2021 / CWE-602, CWE-347)**: Token verification hardening, algorithm allowlisting, `HttpOnly` cookie storage, and backend validation enforcement.
- **Structured Assessment & PDF Report**: Markdown + compiled PDF report (`week-06/report/`), methodology, and developer mitigation playbook (`week-06/documentation/`).
