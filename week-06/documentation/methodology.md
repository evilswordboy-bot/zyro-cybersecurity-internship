# Web & API Security Assessment Methodology (Week 6)

This methodology aligns with the **OWASP Web Security Testing Guide (WSTG v4.2)** and **OWASP API Security Top 10 (2023)** for evaluating modern single-page applications (SPAs) and REST APIs within an authorized, isolated laboratory environment.

---

## 1. Pre-Assessment & Lab Verification

1. **Scope Confirmation:** Verify that the target URL resolves strictly to the isolated local or host-only lab network provisioned in Week 1.
2. **Application Baseline:** Confirm HTTP reachability and inspect client-side SPA routing and API traffic using Browser DevTools (`Network`, `Application`, `Sources`).
3. **Challenge Tracking:** Navigate to `/#/score-board` (if enabled in the deployed Juice Shop version) to monitor progress across assessment categories.

---

## 2. Assessment Focus Areas

### Area A — Broken Access Control (WSTG-ATHZ-01 / WSTG-ATHZ-02)
- **Objective:** Verify whether sensitive administrative views, diagnostic routes, or backend API endpoints enforce authentication and role-based authorization server-side.
- **Inspection Approach:**
  - Review SPA route definitions and API request patterns observed during normal browsing.
  - Compare responses when requests are issued unauthenticated or with a standard low-privilege account versus privileged expectations.
  - Confirm whether access decisions rely solely on UI visibility (hidden routes/buttons) rather than backend middleware enforcement.

### Area B — Insecure Direct Object Reference / BOLA (WSTG-ATHZ-04 / API1:2023)
- **Objective:** Identify API endpoints that reference user-owned resources (such as shopping baskets, orders, profiles, or feedback records) via predictable identifiers.
- **Inspection Approach:**
  - Create two separate test accounts (`User A` and `User B`) inside the lab instance to test horizontal isolation cleanly.
  - Observe numeric, sequential, or easily enumerable identifiers in REST URLs, query parameters, or JSON request bodies.
  - Verify whether the backend validates resource ownership against the authenticated session/token subject before returning or mutating data.

### Area C — Client-Side Trust & JWT Weaknesses (WSTG-SESS-10 / WSTG-CLNT-01)
- **Objective:** Evaluate how session tokens (JWTs) and client-side validation checks are generated, stored, and verified.
- **Inspection Approach:**
  - Inspect `localStorage`, `sessionStorage`, cookies, and `Authorization: Bearer` headers in Browser DevTools.
  - Decode JWT headers and payload claims (base64url) to verify whether sensitive attributes (role, email, user ID) are exposed or relied upon without strict server-side verification.
  - Audit client-side form/UI restrictions (disabled controls, price/quantity checks, frontend role flags) to confirm whether the server independently re-validates every business rule.

---

## 3. Evidence & Documentation Standards

Every confirmed finding must record:
1. **Vulnerability** (Name, Category, OWASP/CWE mapping)
2. **Location** (Specific UI route or REST API endpoint)
3. **Description** (Root cause in application architecture or access-control logic)
4. **Impact** (Realistic confidentiality, integrity, and business risk)
5. **Evidence** (Sanitized screenshot from the isolated lab demonstrating the behavior)
6. **Mitigation** (Concrete, developer-actionable code and configuration fixes)
