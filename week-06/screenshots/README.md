# Week 6 Evidence Gallery

This directory is reserved for screenshots captured from your **isolated Week 1 OWASP Juice Shop lab instance** during Week 6 verification.

> **Important:** Capture genuine screenshots directly from your local/host-only lab environment. Do not target external or public systems.

---

## Required Evidence Files

### Figure 1: Target Availability & Score Board
- **Filename:** `01-juice-shop-scoreboard.png`
- **What to Capture:** Browser view confirming OWASP Juice Shop is running on your isolated lab host/port and displaying the Score Board (`/#/score-board`).

### Figure 2: Broken Access Control Finding
- **Filename:** `02-broken-access-control.png`
- **What to Capture:** Browser or DevTools Network panel showing access to a restricted page or administrative API endpoint without appropriate authentication or authorization privileges.

### Figure 3: Insecure Direct Object Reference (IDOR) Finding
- **Filename:** `03-idor-evidence.png`
- **What to Capture:** DevTools Network / proxy request-response pair demonstrating an object referenced by a predictable ID (e.g., basket, order, or profile ID) where modifying the identifier returns or affects another user's resource.

### Figure 4: Client-Side Trust / JWT Weakness Finding
- **Filename:** `04-jwt-client-trust.png`
- **What to Capture:** DevTools Application/Storage or Network inspector showing how JWT claims or client-side validation checks are handled and the observed impact when client-side trust is bypassed.
