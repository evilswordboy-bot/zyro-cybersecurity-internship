# Week 5 Evidence Gallery

This directory contains the captured photographic evidence proving each stage of the privilege escalation lifecycle.

---

### Figure 1: Initial Low-Privilege Foothold
- **Filename:** `01-initial-access.png`
- **Caption:** Initial low-privilege shell re-established from Week 4 foothold.
- **Proof:** Displays execution of `whoami`, `id`, and `hostname` demonstrating unprivileged user context (`uid=1001`).

---

### Figure 2: System Enumeration
- **Filename:** `02-enumeration.png`
- **Caption:** Automated system audit using LinPEAS and manual permission checks.
- **Proof:** Shows comprehensive discovery output highlighting system permissions, sudo configuration, and active services.

---

### Figure 3: Identified Escalation Vector
- **Filename:** `03-escalation-vector.png`
- **Caption:** Detailed inspection of the specific local privilege escalation vulnerability.
- **Proof:** Shows file permissions, SUID bits, or sudo delegation rules confirming the exploitable condition.

---

### Figure 4: Controlled Escalation Execution
- **Filename:** `04-successful-escalation.png`
- **Caption:** Execution of the authorized privilege escalation vector in the lab sandbox.
- **Proof:** Shows sequential commands transitioning execution context to superuser.

---

### Figure 5: Root / Admin Confirmation
- **Filename:** `05-root-confirmation.png`
- **Caption:** Mathematical verification of elevated superuser status.
- **Proof:** Displays output of `id` (`uid=0(root) gid=0(root)`) and `whoami` confirming complete root authority.
