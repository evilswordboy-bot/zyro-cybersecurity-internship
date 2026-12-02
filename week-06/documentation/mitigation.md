# Developer Remediation & Secure Engineering Playbook

This playbook provides actionable remediation patterns for eliminating **Broken Access Control**, **Insecure Direct Object References (IDOR)**, and **Client-Side Trust / JWT Weaknesses** in modern Node.js / Express and SPA architectures.

---

## 1. Remediating Broken Access Control (CWE-284 / CWE-862)

### Root Cause
Relying on client-side SPA route guards, hidden UI links, or security-by-obscurity paths without enforcing authentication and role checks on every backend API route.

### Engineering Fixes
1. **Deny by Default:** Apply authentication middleware globally and explicitly mark only public endpoints (e.g., login, public catalog).
2. **Enforce Server-Side RBAC/ABAC:** Check the authenticated user's verified role on the server before executing privileged handlers.
3. **Protect Static/Diagnostic Assets:** Restrict administrative panels, metrics, and diagnostic files using server-side auth middleware or remove them from production builds.

### Reference Implementation (Express.js)
```javascript
// Enforce authentication and explicit role authorization on every privileged route
function requireRole(allowedRoles) {
  return (req, res, next) => {
    if (!req.user) {
      return res.status(401).json({ error: 'Authentication required' });
    }
    if (!allowedRoles.includes(req.user.role)) {
      return res.status(403).json({ error: 'Forbidden: insufficient privileges' });
    }
    return next();
  };
}

app.get('/api/admin/audit-logs', authenticateToken, requireRole(['admin']), adminController.getLogs);
```

---

## 2. Remediating Insecure Direct Object References / IDOR (CWE-639)

### Root Cause
Exposing sequential primary keys (e.g., `/api/orders/1042`) and fetching records solely by the client-supplied ID without binding the query to the authenticated user's identity.

### Engineering Fixes
1. **Always Enforce Object-Level Ownership:** Scope database queries by both the requested resource ID **and** the authenticated `req.user.id` derived from the verified server session/JWT.
2. **Use Non-Sequential Identifiers (UUIDv4):** Replace auto-incrementing integer IDs in external APIs with cryptographically random UUIDs as defense-in-depth (note: UUIDs alone do *not* replace authorization checks).
3. **Avoid Trusting User IDs in Request Bodies:** Derive the acting user from the verified session context, never from a client-supplied `userId` field.

### Reference Implementation (Ownership-Scoped Query)
```javascript
app.get('/api/baskets/:basketId', authenticateToken, async (req, res) => {
  const basket = await BasketModel.findOne({
    where: {
      id: req.params.basketId,
      userId: req.user.id // Mandatory ownership binding from verified token
    }
  });

  if (!basket) {
    // Return 404 or 403 consistently to avoid confirming existence of other users' IDs
    return res.status(404).json({ error: 'Basket not found' });
  }

  return res.json(basket);
});
```

---

## 3. Remediating Client-Side Trust & JWT Weaknesses (CWE-602 / CWE-347)

### Root Cause
Accepting client-calculated values (prices, totals, role flags) without server validation, storing sensitive tokens in script-accessible storage (`localStorage`), or verifying JWTs without strict algorithm pinning and strong signing keys.

### Engineering Fixes
1. **Strict JWT Verification & Algorithm Pinning:**
   - Explicitly specify allowed algorithms (e.g., `algorithms: ['HS256']` or `['RS256']`) to prevent `alg: none` or asymmetric/symmetric key-confusion attacks.
   - Use high-entropy secrets (256+ bits) or asymmetric keys managed via a secrets manager, never hardcoded weak strings.
   - Enforce short token lifetimes (`exp`) and validate `iss` / `aud` claims.
2. **Harden Token Storage:** Store session tokens in `HttpOnly`, `Secure`, `SameSite=Strict` cookies rather than `localStorage` where XSS can read them.
3. **Zero Trust in Client-Side Controls:** Recompute all prices, discounts, permissions, and input constraints on the server; treat frontend validation strictly as a UX convenience.

### Reference Implementation (Hardened JWT Verification)
```javascript
const jwt = require('jsonwebtoken');

function authenticateToken(req, res, next) {
  const token = req.cookies?.session_token;
  if (!token) {
    return res.status(401).json({ error: 'Missing session token' });
  }

  try {
    const payload = jwt.verify(token, process.env.JWT_PUBLIC_KEY, {
      algorithms: ['RS256'],        // Strict algorithm allowlist
      issuer: 'urn:app:auth',
      audience: 'urn:app:api'
    });
    req.user = { id: payload.sub, role: payload.role };
    return next();
  } catch (err) {
    return res.status(401).json({ error: 'Invalid or expired token' });
  }
}
```
