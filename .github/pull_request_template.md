## Summary

Explain the requirement and the business/technical reason for this change.

## Change impact

### Added

- 

### Updated

- 

### Removed

- 

## Type of change

- [ ] New iFlow setup
- [ ] iFlow logic change
- [ ] Mapping change
- [ ] Groovy/script change
- [ ] XSLT change
- [ ] Adapter/channel change
- [ ] Parameter/property change
- [ ] Error handling change
- [ ] CI/CD workflow change
- [ ] Documentation only

## CPI details

| Item | Value |
|---|---|
| iFlow ID | |
| CPI package ID | |
| Source branch | |
| Target branch | |
| Source system | |
| Target system | |
| Trigger type | HTTP / SOAP / SFTP / JMS / Event / Timer / Other |

## Environment movement plan

| Environment | Action | Package/target | Approval required | Notes |
|---|---|---|---|---|
| Sandbox | Upload/deploy from feature branch | | Developer/Lead | |
| Develop | Auto upload/deploy after merge to `develop` | | PR approver | |
| Test/UAT | Promote release branch/tag or manual workflow | | Test/UAT approver | |
| Production | Controlled release | | CAB/Prod approver | |

## Validation checklist

- [ ] `SCI_IFLOW_ID` matches the root iFlow folder name.
- [ ] `META-INF/MANIFEST.MF` is aligned with `SCI_IFLOW_ID`.
- [ ] `.iflw` file name is aligned with `SCI_IFLOW_ID`.
- [ ] Feature upload workflow completed successfully.
- [ ] Sandbox deployment/test completed successfully, if applicable.
- [ ] Added/updated/removed files are expected.
- [ ] Required parameter/property changes are documented.
- [ ] No service keys, secrets, zip files, or temporary files are committed.
- [ ] Downstream impact is reviewed.
- [ ] Rollback approach is known.

## Test evidence

Add CPI monitor message IDs, screenshots, payload samples, workflow run links, or Postman evidence.

## Manual configuration required

Mention any CPI security material, credential, certificate, JMS queue, number range, externalized parameter, or endpoint setup required before deployment.

## Rollback plan

Describe how to restore the previous working version if deployment fails.

## Deployment notes

Mention sequencing, dependency, downtime, release window, or transport requirement.
