# Change Impact Guide

Use this guide when preparing a pull request from `feature/*` to `develop`.

Every PR should clearly explain what is being added, updated, or removed, and how the change will move through environments.

## Change types

| Change type | Meaning | Example |
|---|---|---|
| Add | New file, new mapping, new script, new parameter, or new iFlow object. | New value mapping or new receiver channel. |
| Update | Existing object changed. | Updated Groovy script, XSLT, mapping, endpoint, or retry logic. |
| Remove | Existing object deleted or disabled. | Removed old receiver, unused script, obsolete parameter. |

## Required PR explanation

For each change, mention:

1. What changed.
2. Why it changed.
3. Which CPI object/file is impacted.
4. Which environment will receive the change.
5. Whether any manual configuration is needed.
6. Rollback approach.

## Example PR change summary

```md
## Change impact

### Added
- Added receiver channel for ServiceSuite notification publish.
- Added externalized parameter for target endpoint URL.

### Updated
- Updated message mapping to include `UserClass`.
- Updated error handling to return standard fault response.

### Removed
- Removed old hardcoded endpoint from content modifier.

## Environment movement

| Environment | Action | Notes |
|---|---|---|
| Sandbox | Upload and deploy from feature branch | Developer testing only. |
| Develop | Auto upload/deploy after merge to develop | Requires PR approval. |
| Test/UAT | Promote release branch/tag | Requires test approval. |
| Production | Controlled deployment | Requires CAB/business approval. |
```

## Removal checklist

Before removing a file, mapping, script, or adapter:

- [ ] Confirm it is not referenced by the `.iflw` model.
- [ ] Confirm no runtime parameter depends on it.
- [ ] Confirm rollback is possible.
- [ ] Mention the removal in the PR description.

## Parameter checklist

When adding or changing externalized parameters:

- [ ] Update `parameters.prop` or relevant environment property files.
- [ ] Mention default values.
- [ ] Mention environment-specific values.
- [ ] Confirm secrets are not committed.

## Deployment plan automation

The repository includes a workflow named **Create Deployment Plan**.

When a PR is opened from `feature/*` to `develop`, it automatically comments on the PR with:

- Source and target branch.
- iFlow ID.
- Sandbox and develop package IDs.
- Added files.
- Updated files.
- Removed files.
- Renamed files.
- Environment movement plan.
- Reviewer checklist.

The generated plan should be reviewed together with the manual PR description.
