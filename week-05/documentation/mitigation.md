# Defensive Mitigation & System Hardening Playbook

This technical guide provides system administrators and blue team engineers with concrete configuration steps to prevent local privilege escalation on Linux hosts.

---

## 1. SUID / SGID Binary Hardening

### Auditing SUID Binaries
Run a monthly audit to discover all binaries operating with the Setuid flag:
```bash
find / -perm -u=s -type f 2>/dev/null > /var/log/suid_audit_current.txt
```

### Removing SUID Bit from Dangerous Utilities
Standard utilities like `vim`, `find`, `nmap`, or interpreters should never possess the SUID bit:
```bash
chmod u-s /usr/bin/find
chmod u-s /usr/bin/vim
```

---

## 2. Sudoers Policy Hardening

### Golden Rules for `/etc/sudoers`
1. Never use `NOPASSWD: ALL`.
2. Avoid wildcard characters (`*`) in commands.
3. Restrict shell escape utilities (e.g. `vi`, `less`, `more`, `awk`, `find`).
4. Always edit via `sudo visudo -f /etc/sudoers.d/custom_policy`.

### Hardened Example Configuration
```text
# /etc/sudoers.d/audit_service
appadmin ALL=(ALL) /usr/bin/systemctl restart nginx, /usr/bin/systemctl status nginx
Defaults:appadmin !authenticate, noexec
```

---

## 3. Scheduled Tasks (Cron) Integrity

### Securing Cron Paths & Ownership
All crontab configurations must be owned by `root:root` with permissions `600` or `700`:
```bash
chown -R root:root /etc/crontab /etc/cron.*
chmod -R 700 /etc/cron.d /etc/cron.daily /etc/cron.hourly /etc/cron.weekly /etc/cron.monthly
```

---

## 4. Kernel Hardening (`sysctl.conf`)

Add the following kernel parameters to `/etc/sysctl.conf` to impede local exploitation:

```ini
# Restrict access to kernel dmesg logs
kernel.dmesg_restrict = 1

# Restrict ptrace execution across processes
kernel.yama.ptrace_scope = 2

# Enable ASLR (Address Space Layout Randomization)
kernel.randomize_va_space = 2

# Disable unprivileged eBPF
kernel.unprivileged_bpf_disabled = 1
```

Apply immediately:
```bash
sudo sysctl -p
```
