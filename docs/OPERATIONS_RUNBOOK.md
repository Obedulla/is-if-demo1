# Operations Runbook

## Common workflows

### Download latest CPI iFlow into feature branch

Use workflow: **SCI iFlow Download Feature**

Run only from a `feature/*` branch.

Inputs:

- `iflow_id` optional. If empty, `SCI_IFLOW_ID` is used.
- `iflow_version` optional. Default is `active`.

### Upload feature branch to sandbox package

Use workflow: **SCI iFlow Upload Feature**

Run only from a `feature/*` branch.

Inputs:

- `iflow_id` optional.
- `package_id` optional.
- `deploy_after_upload` optional.

### Upload merged develop version

Workflow: **SCI iFlow Upload Develop**

Triggered by push/merge to `develop`.

## Troubleshooting

### `PIPER_APISERVICEKEY missing`

Check that the secret exists in the repository or target environment and contains valid JSON.

### `Folder <iFlow ID> not found`

Check that:

- `SCI_IFLOW_ID` is correct.
- The iFlow was downloaded and committed.
- The folder name matches `SCI_IFLOW_ID` exactly.

### `MANIFEST.MF not found`

Expected path:

```text
<SCI_IFLOW_ID>/META-INF/MANIFEST.MF
```

Run the feature download workflow again if the artifact structure is incomplete.

### Upload succeeds but deployment fails

Check:

- CPI package exists.
- Service key has required permissions.
- iFlow technical ID is correct.
- Runtime dependencies such as credentials, certificates, JMS queues, or externalized parameters exist.

## Rollback

Recommended rollback options:

1. Re-run deployment from the last known good commit.
2. Re-upload the previous iFlow version from CPI if retained.
3. Revert the PR and allow the workflow to upload the reverted version.

## Audit evidence

For each release, keep:

- PR link
- GitHub Actions workflow run link
- CPI MPL/message IDs
- Deployment timestamp
- Approver name
