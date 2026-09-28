# Technical Security Audit & Hardening Report

**Engagement:** Zyroo Cybersecurity Internship — Week 4 Capstone  
**Target Node:** 192.168.56.101 (Isolated Host-Only Virtual Subnet)  
**Lead Engineer:** Sakthibalan S (evilswordboy-bot)  
**Date:** September 2026  

---

## 1. Executive Summary
An in-depth security audit was conducted against internal target infrastructure to validate discovered vulnerabilities, assess organizational risk under CVSS v3.1 standards, and implement verifiable defense-in-depth remediations.

## 2. Methodology (NIST SP 800-115)
1. Network Service Enumeration
2. Vulnerability Correlation & CVSS Scoring
3. Risk & Impact Analysis
4. Defensive Patching & Hardening
5. Verification Re-scan & Post-Audit Sign-Off

## 3. Findings & Remediations
All critical exposure vectors (FTP backdoor, Samba command injection, UnrealIRCd trojan) have been decommissioned or secured via host firewalls and daemon configuration hardening.
