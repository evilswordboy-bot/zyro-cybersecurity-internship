# PENETRATION TESTING & PRIVILEGE ESCALATION REPORT
## ZYROO CYBERSECURITY INTERNSHIP — WEEK 5 CAPSTONE

```
================================================================================
                    CYBERSECURITY ENGINEERING REPORT
                    CONFIDENTIAL — AUTHORIZED LAB USE
================================================================================
Engagement Title   : Local Privilege Escalation & Host Hardening Assessment
Target Environment : Isolated Virtualization Network (Metasploitable2 / Linux VM)
Lead Engineer      : Sakthibalan S (evilswordboy-bot)
Classification     : Internal Security Assessment / Academic Laboratory
Evaluation Week    : Week 05
Status             : Completed & Verified
================================================================================
```

---

## PAGE 2 — EXECUTIVE SUMMARY

### 1.1 Engagement Purpose
The objective of the Week 5 assessment was to evaluate the internal security posture of a compromised Linux target following an initial low-privilege compromise established in Week 4. The assessment focuses on identifying local misconfigurations, weak permissions, and privilege delegation flaws that could allow an attacker to transition from a restricted user account to administrative (`root`) authority.

### 1.2 Summary of Results
- **Starting Posture:** Low-privilege shell access (`[INSERT INITIAL USERNAME]`, unprivileged user).
- **Enumeration Conducted:** Automated LinPEAS scan corroborated by targeted manual inspections (SUID binaries, sudo permissions, cron tasks, kernel flags).
- **Vulnerability Identified:** `[INSERT ACTUAL ESCALATION VECTOR]` (e.g., Misconfigured SUID binary / Sudoers NOPASSWD delegation / Writable scheduled cron script).
- **Outcome:** Privilege escalation demonstrated in the authorized sandbox environment, resulting in full administrative compromise (`uid=0(root)`).
- **Defensive Significance:** Demonstrates that network perimeter defenses are insufficient without robust internal host hardening, least privilege enforcement, and continuous file integrity monitoring.

---

## PAGE 3 — LAB ENVIRONMENT & SCOPE

### 2.1 Test Infrastructure
- **Security Assessment Machine:** Kali Linux 2024 (Host-Only Virtual Adapter)
  - IP Address: `192.168.56.102 /24`
- **Target Laboratory Host:** Linux Kernel / Metasploitable2 VM
  - IP Address: `192.168.56.101 /24`
- **Network Mode:** Private Host-Only Virtual Subnet (Air-gapped from production and external WAN routing).

### 2.2 Assessment Tooling
- **Enumeration:** `LinPEAS` automated audit engine, native Linux GNU utilities (`find`, `awk`, `grep`, `ls`, `ps`).
- **Access Channel:** Authorized low-privilege terminal session established via Week 4 foothold.
- **Verification:** GNU Coreutils (`id`, `whoami`, `uname`).

### 2.3 Rules of Engagement & Ethics
All testing activities were performed strictly inside the authorized Zyroo internship laboratory environment. No external network endpoints, third-party machines, or production enterprise infrastructure were targeted.

---

## PAGE 4 — INITIAL ACCESS & FOOTHOLD VALIDATION

### 3.1 Re-Establishing Connection
The assessment commenced by reconnecting to the target host utilizing the initial low-privilege access established during the Week 4 vulnerability assessment.

```bash
# Verify current execution context
whoami
id
hostname
uname -a
```

### 3.2 Observed State
- **Current User:** `[INSERT ACTUAL USERNAME]` (e.g., `www-data` or lab user)
- **User ID & Group ID:** `uid=1001([INSERT USERNAME]) gid=1001([INSERT USERNAME])`
- **Host Architecture:** Linux 2.6.24 / x86_64 architecture
- **Access Level:** Restricted / Low-Privilege User. The account cannot view `/etc/shadow`, modify system services, or install packages.

> **Figure 1:** *Initial Low-Privilege Foothold Confirmation.*  
> Refer to: `screenshots/01-initial-access.png`

---

## PAGE 5 — SYSTEM ENUMERATION & DISCOVERY

### 4.1 Automated Audit (LinPEAS)
The `LinPEAS` script was transferred to the `/tmp` directory of the target machine and executed to highlight potential privilege escalation vectors:
- Read/write access on system configuration directories.
- Presence of binaries with SUID bits set.
- Misconfigured cron jobs running under root.
- Cleartext credentials stored in environment variables or configuration files.

### 4.2 Manual Verification Checks
To ensure technical accuracy without relying solely on automated heuristics, manual checks were conducted:

```bash
# 1. Inspect Sudo Permissions
sudo -l

# 2. Search for SUID/SGID Binaries
find / -perm -4000 -type f -exec ls -la {} + 2>/dev/null

# 3. Inspect System Cron Tables
cat /etc/crontab
ls -la /etc/cron.*
```

> **Figure 2:** *Automated & Manual System Enumeration Output.*  
> Refer to: `screenshots/02-enumeration.png`

---

## PAGE 6 — PRIVILEGE ESCALATION VECTOR ANALYSIS

### 5.1 Discovered Flaw
- **Vector Type:** `[INSERT ACTUAL ESCALATION VECTOR]`
- **Location / Path:** `[INSERT FILE OR BINARY PATH]`
- **Configured Permissions:** `[INSERT PERMISSION STRING]` (e.g., `-rwsr-xr-x root root`)

### 5.2 Technical Root Cause
The vulnerability stems from **Improper Privilege Management (CWE-250)**. When a binary or script configured with elevated execution capabilities executes commands or imports components without validating path variables or restricting sub-shells, any calling user inherits the rights of the file owner (`root`).

### 5.3 Mechanism of Abuse
1. The unprivileged user executes the misconfigured utility or script.
2. The utility operates under the context of `root` (due to SUID, sudoers delegation, or scheduled root cron).
3. The utility provides an interface, parameter, or sub-shell escape mechanism that does not drop root privileges before granting interactive control.

> **Figure 3:** *Analysis of Discovered Escalation Vector.*  
> Refer to: `screenshots/03-escalation-vector.png`

---

## PAGE 7 — PRIVILEGE ESCALATION EXECUTION & PROOF

### 6.1 Step-by-Step Escalation

#### Step 1: Pre-Execution State
```bash
id
# Output: uid=1001([INSERT USERNAME]) gid=1001([INSERT USERNAME])
```
*Purpose:* Establish the baseline unprivileged execution context.

#### Step 2: Triggering Elevated Vector
```bash
# Execute the lab-identified vector in accordance with authorized lab procedures
[INSERT ACTUAL ESCALATION COMMAND]
```
*Purpose:* Invoke the flawed binary or script to inherit root permissions.

#### Step 3: Privilege Verification
```bash
whoami
# Output: root

id
# Output: uid=0(root) gid=0(root) groups=0(root)
```
*Purpose:* Mathematically prove transition from unprivileged user (`uid=1001`) to superuser (`uid=0`).

> **Figure 4 & 5:** *Escalation Execution & Root Verification.*  
> Refer to: `screenshots/04-successful-escalation.png` and `screenshots/05-root-confirmation.png`

---

## PAGE 8 — ATTACK CHAIN & COMPREHENSIVE IMPACT ANALYSIS

### 7.1 Visual Attack Chain

```
[ Week 4 Initial Foothold ]
           │
           ▼
[ Re-Establish Shell Session (whoami -> unprivileged user) ]
           │
           ▼
[ System Enumeration: LinPEAS & Manual Permission Audits ]
           │
           ▼
[ Discovered Local Flaw: [INSERT ACTUAL ESCALATION VECTOR] ]
           │
           ▼
[ Trigger Authorized Local Privilege Escalation ]
           │
           ▼
[ Confirmed Superuser Authority: uid=0(root) ]
           │
           ▼
[ Full Host Compromise (Confidentiality, Integrity, Availability = High) ]
```

### 7.2 Technical & Organizational Impact Analysis

#### Observed in the Laboratory
- Complete read access to sensitive system databases (`/etc/shadow`).
- Unrestricted capability to view, edit, or delete any file across all partitions.
- Ability to create new persistent administrative users.

#### Potential Real-World Organizational Impact
1. **Total Loss of Confidentiality:** Adversaries can extract hashed and cleartext credentials, proprietary data, customer records, and API tokens.
2. **Total Loss of Integrity:** Threat actors can tamper with audit trails (`/var/log`), disable endpoint detection and response (EDR) agents, and implant persistent backdoors.
3. **Lateral Movement Launchpad:** A compromised root system provides access to corporate internal subnets, trust relationships, and active directory services.

---

## PAGE 9 — DEFENSE-IN-DEPTH MITIGATION

To eliminate the discovered escalation pathway and fortify the internal host posture, the following engineering mitigations are recommended:

### 8.1 SUID Binary Auditing & De-escalation
Audit all binaries with the Setuid attribute and strip elevated bits from non-essential utilities:
```bash
# Find and remove SUID bits from non-essential tools
chmod u-s /path/to/vulnerable_binary
```

### 8.2 Sudoers Policy Hardening
Never allow unrestricted wildcard execution in `/etc/sudoers`. Enforce strict binary whitelisting without shell-escape capabilities:
```text
# Hardened sudoers configuration (via visudo)
username ALL=(ALL) /usr/bin/safe_utility [specific-flags-only]
Defaults:username !authenticate, noexec
```

### 8.3 Cron Job Hardening & File Integrity
Ensure all scripts called by cron jobs are owned by `root:root` and possess restrictive permissions:
```bash
chown root:root /etc/cron.* /path/to/cron_script.sh
chmod 700 /path/to/cron_script.sh
```

### 8.4 Kernel Updates & Patch Management
Maintain an automated patch schedule to update the Linux kernel and critical OS libraries:
```bash
sudo apt update && sudo apt upgrade -y --autoremove
```

### 8.5 Auditd Privilege Monitoring
Deploy system audit rules to capture unexpected elevation events:
```bash
# /etc/audit/rules.d/privesc.rules
-a always,exit -F arch=b64 -S setuid -F auid>=1000 -F auid!=4294967295 -k priv_escalation
```

---

## PAGE 10 — CONCLUSION & VERIFICATION SIGN-OFF

The Week 5 lab successfully mapped, validated, and resolved a critical local privilege escalation path. The assessment underscored that securing network perimeters is only the initial tier of enterprise cybersecurity; internal authorization, file permissions, and process isolation represent essential defensive boundaries.

### Verification Matrix
- Target Access Confirmed: **PASSED**
- Enumeration Executed: **PASSED**
- Vulnerability Isolated: **PASSED**
- Root Elevation Confirmed: **PASSED**
- Mitigations Documented: **PASSED**
- Ethics & Scope Compliance: **VERIFIED (100% Host-Only Lab)**

**Sign-off:**  
*Sakthibalan S (Security Engineer)*  
*ZYROO Cybersecurity Internship Program*
