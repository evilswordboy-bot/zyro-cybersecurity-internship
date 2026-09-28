#!/bin/bash
# ==============================================================================
# Host-Based Firewall Hardening Script (iptables)
# Target: 192.168.56.101
# Author: Sakthibalan S (evilswordboy-bot)
# ==============================================================================

# Flush existing rules
iptables -F
iptables -X

# Set default policies
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

# Allow loopback
iptables -A INPUT -i lo -j ACCEPT

# Allow established connections
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Allow SSH only from authorized security workstation
iptables -A INPUT -p tcp -s 192.168.56.102 --dport 22 -j ACCEPT

# Explicitly drop all inbound backdoor ports
iptables -A INPUT -p tcp --dport 21 -j DROP
iptables -A INPUT -p tcp --dport 6200 -j DROP
iptables -A INPUT -p tcp --dport 6667 -j DROP

echo "[+] Defensive firewall rules successfully applied."
