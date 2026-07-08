# Repository Setup Guide

Use this checklist after creating a new repository from the template.

## 1. Repository settings

Enable or verify:

- Actions are enabled.
- Workflow permissions allow read/write where required.
- Branch protection is configured for `main` and `develop`.
- Environments are created for required CPI targets.

## 2. Required repository variables

Create under **Settings > Secrets and variables > Actions > Variables**.

| Variable | Example | Required |
|---|---|---|
| `SCI_IFLOW_ID` | `FFA_ServiceSuite_NotificationPublish_HTTPS_V1` | Yes |
| `SCI_SANDBOX_PACKAGE_ID` | `EQL_FFA_Sys_Sandbox` | Yes |

## 3. Required environment variables

Create an environment named `develop`.

Then create:

| Variable | Example | Required |
|---|---|---|
| `SCI_PACKAGE_ID` | `EQL_FFA_Sys` | Yes |

For additional environments, use the same pattern:

- `test`
- `uat`
- `prod`

## 4. Required secrets

Create under repository or environment secrets:

| Secret | Description |
|---|---|
| `PIPER_APISERVICEKEY` | Full SAP BTP service key JSON for CPI API access. |

## 5. First-time setup flow

1. Create `develop` branch from `main`.
2. Create `feature/initial-download` from `develop`.
3. Run **SCI iFlow Download Feature** on the feature branch.
4. Confirm the iFlow folder exists at repo root.
5. Confirm `MANIFEST.MF` and `.iflw` names are aligned.
6. Run **SCI iFlow Upload Feature**.
7. Create PR to `develop`.
8. Merge after review.

## 6. Security reminders

Never commit:

- `serviceKey.json`
- `.zip` artifacts
- credentials
- certificates/private keys
- CPI tenant URLs containing sensitive values
- payloads containing personal or production-sensitive data
