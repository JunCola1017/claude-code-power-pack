Perform a security audit of $ARGUMENTS. If no argument is given, audit the file most recently discussed or edited.

Check for vulnerabilities across these categories, prioritized by severity:

**Injection (Critical)**
- SQL injection: string concatenation in queries, missing parameterization
- Command injection: unsanitized input passed to shell/exec
- Path traversal: user input used in file paths without validation
- XSS: unescaped user data rendered in HTML/templates
- SSTI: user input in template strings

**Authentication & Authorization (Critical)**
- Missing authentication on sensitive endpoints
- Broken access control (user A can access user B's data)
- Insecure direct object references
- Privilege escalation paths

**Sensitive Data Exposure (High)**
- Hardcoded credentials, API keys, tokens, passwords
- PII logged or stored insecurely
- Sensitive data in URLs (query params, path segments)
- Overly verbose error messages leaking internal details

**Cryptography (High)**
- Weak or deprecated algorithms (MD5, SHA1, DES, ECB mode)
- Hardcoded or predictable IVs/salts
- Improper certificate validation

**Input Validation (Medium)**
- Missing or incomplete input validation
- Integer overflow possibilities
- Regex denial of service (ReDoS) patterns

**Dependencies & Config (Medium)**
- Obvious outdated/vulnerable dependency versions
- Overly permissive CORS settings
- Debug mode or verbose logging enabled in production paths

---

Format your response as:

## 🔒 Security Audit Summary
[Overall risk level: Low / Medium / High / Critical]

## 🚨 Critical Vulnerabilities
[Must fix immediately — exploitable with real impact]

## ⚠️ High / Medium Issues
[Should fix before production — include CVE references if relevant]

## 📝 Low / Informational
[Best practices and hardening suggestions]

## ✅ Security positives
[Good security practices already in place]

For each finding: describe the vulnerability, show the affected code, explain the impact, and provide a concrete fix.
