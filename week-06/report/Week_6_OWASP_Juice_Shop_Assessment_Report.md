# WEB APPLICATION & API SECURITY ASSESSMENT REPORT
## ZYROO CYBERSECURITY INTERNSHIP — WEEK 6

```text
================================================================================
                    CYBERSECURITY ASSESSMENT REPORT
                    CONFIDENTIAL — AUTHORIZED LAB USE
================================================================================
Engagement Title   : Modern Web & API Vulnerability Assessment (OWASP Juice Shop)
Target Environment : Isolated Week 1 Lab Instance (Host-Only / Local Sandbox)
Lead Engineer      : Sakthibalan S (evilswordboy-bot)
Assessment Focus   : Broken Access Control, IDOR, Client-Side / JWT Weaknesses
Evaluation Week    : Week 06
Status             : Documentation & Remediation Ready (Pending Lab Screenshots)
================================================================================
```

---

## 1. Executive Summary

### 1.1 Assessment Purpose
Week 6 shifts focus from host and network infrastructure assessments (Weeks 2–5) to modern Single-Page Application (SPA) and REST API security using the **OWASP Juice Shop** target provisioned during Week 1. The engagement evaluates three foundational modern web vulnerability classes: **Broken Access Control**, **Insecure Direct Object References (IDOR)**, and **Client-Side Trust / JSON Web Token (JWT) Weaknesses**.

### 1.2 Summary of Categories Covered
| ID | Vulnerability Category | OWASP / CWE Reference | Severity | Remediation Priority |
|:---|:---|:---|:---|:---|
| **JS-01** | Broken Access Control | OWASP A01:2021 / CWE-284, CWE-862 | High | Immediate |
| **JS-02** | Insecure Direct Object Reference (IDOR) | OWASP API1:2023 / CWE-639 | High | Immediate |
| **JS-03** | Client-Side Trust / JWT Weakness | OWASP A07:2021 / CWE-602, CWE-347 | High | Immediate |

---

## 2. Lab Scope, Verification & Tooling

### 2.1 Isolated Test Environment
- **Target Application:** OWASP Juice Shop (Week 1 isolated lab instance)
- **Target URL:** `http://<LAB_HOST>:3000` *(Confirm exact host/port in your isolated lab)*
- **Score Board Tracking:** `/#/score-board`
- **Tooling:** Browser Developer Tools (Network, Application/Storage, Console) and optional intercepting proxy (OWASP ZAP / Burp Suite Community)
- **Compliance & Rules of Engagement:** All verification activities must remain strictly inside the isolated Zyroo internship laboratory. No public websites, external IP addresses, or third-party systems were or may be tested.

### 2.2 Target Verification Record
- **Verification Check:** Confirm Juice Shop is running, responsive, and displaying `/#/score-board`.
- **Evidence Reference:** `screenshots/01-juice-shop-scoreboard.png` *(Capture from your running lab instance)*

---

## 3. Finding JS-01: Broken Access Control

### 3.1 Vulnerability Metadata
- **Vulnerability:** Broken Access Control (Missing Function-Level / Route-Level Authorization)
- **Category / Mapping:** OWASP Top 10 A01:2021 | CWE-284 (Improper Access Control), CWE-862 (Missing Authorization)
- **Location:** `[INSERT OBSERVED RESTRICTED PAGE OR API ENDPOINT, e.g., Admin / Diagnostic Route]`

### 3.2 Description
Broken Access Control occurs when an application fails to enforce authentication or role-based authorization checks on the server before serving restricted views, administrative functions, or sensitive API endpoints. In modern SPA architectures, developers sometimes hide links in the frontend navigation or check user roles only in client-side JavaScript while leaving the underlying REST API route or static resource accessible to unauthenticated or standard users.

### 3.3 Impact
An unauthorized user or low-privilege account can access restricted functionality, view sensitive operational or user data, or invoke administrative actions that violate confidentiality and system integrity.

### 3.4 Evidence
- **Observed Result:** `[INSERT BRIEF OBSERVATION OF HTTP STATUS / RESTRICTED VIEW ACCESSED IN LAB]`
- **Screenshot Reference:** `screenshots/02-broken-access-control.png` *(Pending capture from isolated lab)*

### 3.5 Mitigation
- Enforce **deny-by-default** authentication and explicit role-based access control (RBAC) middleware on every backend API route.
- Never rely on hidden frontend routes or client-side role checks as security boundaries.
- Protect or remove exposed administrative, diagnostic, and configuration endpoints before deployment.

---

## 4. Finding JS-02: Insecure Direct Object Reference (IDOR)

### 4.1 Vulnerability Metadata
- **Vulnerability:** Insecure Direct Object Reference (IDOR) / Broken Object Level Authorization (BOLA)
- **Category / Mapping:** OWASP API1:2023 | CWE-639 (Authorization Bypass Through User-Controlled Key)
- **Location:** `[INSERT OBSERVED API ENDPOINT WITH PREDICTABLE ID, e.g., Basket / Order / Profile Endpoint]`

### 4.2 Description
IDOR arises when an application exposes direct references to internal database records—such as sequential integer IDs for user profiles, shopping baskets, or order receipts—and retrieves or modifies the record using the client-supplied identifier without verifying that the authenticated user owns the target object.

### 4.3 Impact
An authenticated attacker (or in severe cases, an unauthenticated requester) can enumerate predictable object identifiers to read, tamper with, or delete other users' private records, exposing Personally Identifiable Information (PII), order histories, or account state across tenant/user boundaries.

### 4.4 Evidence
- **Observed Result:** `[INSERT BRIEF OBSERVATION OF REQUEST/RESPONSE FOR DIFFERENT USER ID IN LAB]`
- **Screenshot Reference:** `screenshots/03-idor-evidence.png` *(Pending capture from isolated lab)*

### 4.5 Mitigation
- Bind every object lookup and mutation on the backend to the **authenticated user identity** extracted from the verified server-side session or token (`WHERE id = :resourceId AND userId = :authenticatedUserId`).
- Never trust client-supplied `userId` or `ownerId` parameters in request bodies or query strings.
- Adopt non-sequential, cryptographically random UUIDs (`UUIDv4`) as defense-in-depth alongside mandatory server-side ownership checks.

---

## 5. Finding JS-03: Client-Side Trust & JWT Weaknesses

### 5.1 Vulnerability Metadata
- **Vulnerability:** Client-Side Trust Bypass / Improper JSON Web Token (JWT) Validation
- **Category / Mapping:** OWASP A07:2021 / A08:2021 | CWE-602 (Client-Side Enforcement of Server-Side Security), CWE-347 (Improper Verification of Cryptographic Signature)
- **Location:** `[INSERT OBSERVED TOKEN ENDPOINT / STORAGE KEY / CLIENT-SIDE VALIDATION ROUTE]`

### 5.2 Description
Client-side trust and JWT weaknesses occur when an application either:
1. Enforces business logic, input limits, pricing, or authorization rules solely in browser JavaScript without re-validating them on the server, or
2. Issues JWTs with weak signing practices (weak secrets, missing algorithm allowlists, overly permissive claim trust, or storage in `localStorage` exposed to client-side scripts) and fails to perform strict server-side cryptographic verification and claim validation.

### 5.3 Impact
Users or attackers can tamper with client-side requests, bypass frontend validation controls, inspect exposed claims inside base64url-encoded JWT payloads, or undermine session/privilege integrity if token verification is weak or misconfigured.

### 5.4 Evidence
- **Observed Result:** `[INSERT BRIEF OBSERVATION OF DECODED TOKEN / CLIENT CONTROL BYPASS IN LAB]`
- **Screenshot Reference:** `screenshots/04-jwt-client-trust.png` *(Pending capture from isolated lab)*

### 5.5 Mitigation
- Perform **strict server-side JWT verification** using an explicit algorithm allowlist (`RS256` or `HS256` with high-entropy keys managed securely), rejecting unsigned (`none`) tokens and validating `exp`, `iss`, and `aud` claims.
- Store session tokens in `HttpOnly`, `Secure`, `SameSite=Strict` cookies rather than `localStorage`.
- Re-validate all authorization decisions, prices, quantities, and business rules independently on the backend.

---

## 6. Conclusion & Final Verification Checklist

### 6.1 Summary
Addressing Broken Access Control, IDOR, and Client-Side/JWT weaknesses requires shifting all security enforcement from the browser to the backend API layer: every endpoint must authenticate the caller, verify explicit role permissions, enforce object-level ownership, and strictly validate cryptographic tokens and business inputs server-side.

### 6.2 Final Verification Checklist
- [ ] Juice Shop verified running and reachable in isolated Week 1 lab (`01-juice-shop-scoreboard.png`)
- [ ] Broken Access Control verified and screenshot captured (`02-broken-access-control.png`)
- [ ] IDOR verified and screenshot captured (`03-idor-evidence.png`)
- [ ] Client-side / JWT weakness verified and screenshot captured (`04-jwt-client-trust.png`)
- [x] Report covers Vulnerability, Location, Description, Impact, Evidence slot, and Mitigation for all three categories
- [x] PDF report generated and saved in `week-06/report/`
- [x] Developer mitigation playbook documented in `week-06/documentation/mitigation.md`
- [ ] Repository updated with final screenshots and pushed to GitHub
