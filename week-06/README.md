# Week 6 — OWASP Juice Shop Web & API Security Assessment

**Broken Access Control, Insecure Direct Object References (IDOR), and Client-Side / JWT Weaknesses**

[![Lab Environment](https://img.shields.io/badge/Lab%20Environment-Isolated%20Host--Only-003B57.svg?style=for-the-badge)]()
[![Target: OWASP Juice Shop](https://img.shields.io/badge/Target-OWASP%20Juice%20Shop-E95420.svg?style=for-the-badge)](https://owasp.org/www-project-juice-shop/)
[![Standard: OWASP WSTG](https://img.shields.io/badge/Standard-OWASP%20WSTG%20v4.2-557C94.svg?style=for-the-badge)](https://owasp.org/www-project-web-security-testing-guide/)
[![Difficulty: Intermediate](https://img.shields.io/badge/Difficulty-Intermediate-orange.svg?style=for-the-badge)]()

**Author / Security Engineer:** Sakthibalan S ([evilswordboy-bot](https://github.com/evilswordboy-bot))  
**Repository:** [https://github.com/evilswordboy-bot/zyro-cybersecurity-internship](https://github.com/evilswordboy-bot/zyro-cybersecurity-internship)  
**Program:** ZYROO Cybersecurity Internship — Week 6

---

## Executive Summary

Week 6 transitions from host and network security (Weeks 2–5) back to modern web application and REST API security using the **OWASP Juice Shop** target established in Week 1 inside an isolated lab environment.

This milestone documents an OWASP Web Security Testing Guide (WSTG) aligned assessment across three high-priority modern web/API vulnerability classes:
1. **Broken Access Control (OWASP A01:2021 / CWE-284, CWE-862)** — Missing or improperly enforced server-side authentication and role-based authorization checks on restricted pages or API routes.
2. **Insecure Direct Object Reference / BOLA (OWASP API1:2023 / CWE-639)** — Predictable object identifiers exposed in API routes without server-side ownership validation.
3. **Client-Side Trust & JWT Weaknesses (OWASP A07:2021 / CWE-602, CWE-347)** — Reliance on client-side enforcement controls or weak token validation assumptions.

> **Lab Status Note:** Report structure, methodology, risk analysis, and developer remediation playbooks are complete. Capture and attach live screenshots from your running isolated Week 1 Juice Shop instance into `screenshots/` before final internship submission.

---

## Scope & Isolated Lab Environment

All testing and verification activities are restricted strictly to the isolated lab environment provisioned in Week 1:
- **Target Application:** OWASP Juice Shop (Isolated Local / Host-Only Lab Instance)
- **Score Board Tracking Route:** `/#/score-board`
- **Assessment Tooling:** Browser DevTools (Network, Application/Storage, Console), and optional intercepting proxy (OWASP ZAP / Burp Suite Community)
- **Rules of Engagement:** Strictly confined to the local Zyroo internship lab; zero testing against external domains, public IPs, or third-party systems.

---

## Assessment Coverage Matrix

Each finding is documented across the six required assessment fields (**Vulnerability**, **Location**, **Description**, **Impact**, **Evidence**, **Mitigation**):

| Finding ID | Category | CWE Mapping | Target Location | Evidence File | Status |
|:---|:---|:---|:---|:---|:---|
| **JS-00** | Lab Verification & Score Board | — | `/#/score-board` | `screenshots/01-juice-shop-scoreboard.png` | Pending Lab Capture |
| **JS-01** | Broken Access Control | CWE-284 / CWE-862 | `[INSERT OBSERVED ROUTE]` | `screenshots/02-broken-access-control.png` | Pending Lab Capture |
| **JS-02** | Insecure Direct Object Reference (IDOR) | CWE-639 | `[INSERT OBSERVED API ENDPOINT]` | `screenshots/03-idor-evidence.png` | Pending Lab Capture |
| **JS-03** | Client-Side Trust / JWT Weakness | CWE-602 / CWE-347 | `[INSERT OBSERVED TOKEN / UI CHECK]` | `screenshots/04-jwt-client-trust.png` | Pending Lab Capture |

---

## Week 6 Directory Layout

```text
week-06/
├── README.md                                          # Milestone overview, scope, and assessment checklist
├── documentation/
│   ├── methodology.md                                 # OWASP WSTG-aligned inspection & verification workflow
│   └── mitigation.md                                  # Developer remediation & secure coding playbook
├── report/
│   ├── Week_6_OWASP_Juice_Shop_Assessment_Report.md   # Full formal assessment report (Markdown)
│   └── Week_6_OWASP_Juice_Shop_Assessment_Report.pdf  # Compiled formal PDF report
└── screenshots/
    └── README.md                                      # Evidence checklist & screenshot naming guide
```

---

## Deliverables & Verification Checklist

- [ ] **Target Verified:** Juice Shop confirmed running and reachable in the isolated Week 1 lab (`01-juice-shop-scoreboard.png`)
- [ ] **Broken Access Control:** Restricted endpoint/page identified, verified, and captured (`02-broken-access-control.png`)
- [ ] **IDOR:** Predictable object reference tested across user boundaries and captured (`03-idor-evidence.png`)
- [ ] **Client-Side / JWT Weakness:** Client-side control or token handling inspected and captured (`04-jwt-client-trust.png`)
- [x] **Structured Documentation:** Covers Vulnerability, Location, Description, Impact, Evidence slot, and Mitigation for all three categories
- [x] **PDF Report Generated:** Saved at `week-06/report/Week_6_OWASP_Juice_Shop_Assessment_Report.pdf`
- [x] **Mitigation Recommendations:** Detailed secure engineering fixes in `week-06/documentation/mitigation.md`
- [ ] **Final Evidence Commit:** Add captured `.png` files, regenerate PDF if embedding screenshots, and push to GitHub
