# Security Policy

## Secrets and credentials

Never commit secrets or generated credential files to this repository.

Examples of prohibited files/content:

- `serviceKey.json`
- SAP BTP service keys
- CPI credentials
- private keys
- certificates with private key material
- production payloads containing sensitive data

Use GitHub Secrets or Environment Secrets for all sensitive values.

## Supported branches

| Branch | Supported |
|---|---|
| `main` | Yes |
| `develop` | Yes |
| `feature/*` | During active development only |

## Reporting a security issue

Create a private security advisory or contact the repository administrators directly. Do not open a public issue containing credentials, tenant URLs with sensitive tokens, or production payloads.

## Rotation guidance

If a secret is accidentally committed:

1. Revoke/rotate the credential immediately in SAP BTP.
2. Remove the secret from Git history according to your organisation policy.
3. Re-create the GitHub secret with the new value.
4. Re-run the affected workflow.
