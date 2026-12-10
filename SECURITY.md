# Security Policy

## Reporting a vulnerability

If you believe you have found a security vulnerability in the Meirk Solutions Inc. website, please report it privately using GitHub's **Report a vulnerability** button on the repository's Security tab (private vulnerability reporting).

Please do not open a public issue for security problems.

Include, where possible:

- A description of the issue and its potential impact
- Steps to reproduce, or a proof of concept
- The affected URL or file

We aim to acknowledge reports within 5 business days. Please allow reasonable time for a fix before any public disclosure.

## Scope

- The public website and its contact form
- This repository and its automation

Out of scope: denial-of-service testing, social engineering, and testing against third-party services we use.

## Secrets

Credentials, API keys and tokens are never stored in this repository. They live only in the hosting provider's encrypted settings or in GitHub Actions secrets. If a secret is ever committed, treat it as compromised: revoke and rotate it first, then remove it from the history.
