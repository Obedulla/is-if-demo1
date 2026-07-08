# SAP CPI iFlow GitHub CI/CD Template

A user-friendly, production-ready GitHub template for SAP CPI / SAP BTP Integration Suite iFlow CI/CD.

This template helps teams manage one SAP CPI iFlow per repository with standard workflows for download, upload, deployment planning, review, and controlled promotion.

## What this template gives you

- Standard repository structure for one CPI iFlow.
- Feature branch download from CPI.
- Feature branch upload to sandbox CPI package.
- Automatic deployment plan when raising PR from `feature/*` to `develop`.
- Automatic upload/deploy when changes are merged to `develop`.
- Pull request checklist for added, updated, and removed changes.
- Issue templates for iFlow changes and bugs.
- Security policy to avoid committing secrets.
- Operations, setup, branching, and release guides.

## Recommended repository model

Use one generated repository for one SAP CPI iFlow.

Recommended naming:

```text
sci-iflow-<system-or-domain>-<interface-name>
```

Example:

```text
sci-iflow-ffa-servicesuite-notification-publish-https
```

Recommended iFlow root folder:

```text
<SCI_IFLOW_ID>/
```

Example:

```text
FFA_ServiceSuite_NotificationPublish_HTTPS_V1/
```

## Branch strategy

| Branch | Purpose |
|---|---|
| `main` | Template baseline or protected production baseline. |
| `develop` | Integrated development branch. Merge here triggers develop upload/deploy. |
| `feature/*` | Developer changes, CPI download, CPI sandbox upload/testing. |
| `release/*` | Optional release preparation branch for test/UAT/prod movement. |
| `hotfix/*` | Optional urgent fix branch. |

## End-to-end development flow

```text
Create feature branch
        ↓
Run feature download workflow, if needed
        ↓
Change iFlow files
        ↓
Run feature upload workflow to sandbox
        ↓
Create PR from feature/* to develop
        ↓
Automatic deployment plan is added to PR
        ↓
Review PR and validate added/updated/removed changes
        ↓
Merge to develop
        ↓
Develop workflow uploads/deploys to develop CPI package
        ↓
Promote to test/UAT/prod using your release process
```

## Required GitHub variables and secrets

### Repository variables

Create under:

```text
Repository Settings > Secrets and variables > Actions > Variables
```

| Variable | Required | Purpose |
|---|---|---|
| `SCI_IFLOW_ID` | Yes | CPI iFlow technical ID. Also used as the repo root folder name. |
| `SCI_SANDBOX_PACKAGE_ID` | Yes | CPI package ID used for feature branch sandbox upload/testing. |

### Develop environment variable

Create the `develop` environment under:

```text
Repository Settings > Environments > develop
```

Then add:

| Variable | Environment | Required | Purpose |
|---|---|---|---|
| `SCI_PACKAGE_ID` | `develop` | Yes | CPI package ID used after merge to `develop`. |

### Secret

Create under repository secrets or environment secrets:

| Secret | Required | Purpose |
|---|---|---|
| `PIPER_APISERVICEKEY` | Yes | SAP BTP service key JSON used by Piper for CPI download/upload/deploy. |

## Workflows included

### 1. SCI iFlow Download Feature

File:

```text
.github/workflows/feature-download.yml
```

Use from a `feature/*` branch to download an iFlow from CPI into the repository.

What it does:

1. Resolves the source CPI iFlow ID.
2. Downloads the iFlow using Piper.
3. Extracts the artifact into the repo folder named by `SCI_IFLOW_ID`.
4. Updates `META-INF/MANIFEST.MF` with the repo iFlow ID.
5. Renames the `.iflw` file to match the repo iFlow ID.
6. Removes temporary files.
7. Commits and pushes the downloaded iFlow back to the feature branch.

### 2. SCI iFlow Upload Feature

File:

```text
.github/workflows/feature-upload.yml
```

Use from a `feature/*` branch to package and upload the iFlow to the sandbox package.

Optional inputs:

| Input | Purpose |
|---|---|
| `iflow_id` | Override iFlow ID. If blank, `SCI_IFLOW_ID` is used. |
| `package_id` | Override package ID. If blank, `SCI_SANDBOX_PACKAGE_ID` is used. |
| `deploy_after_upload` | Deploy immediately after upload. |

### 3. Create Deployment Plan

File:

```text
.github/workflows/deployment-plan.yml
```

Runs automatically when a PR is opened, updated, or reopened from `feature/*` to `develop`.

It comments on the PR with:

- Source branch and target branch.
- iFlow ID.
- Sandbox package and develop package.
- Added files.
- Updated files.
- Removed files.
- Renamed files.
- Environment movement plan.
- Reviewer checklist.

This makes the PR easier to review because the team can clearly see what is going into `develop` and what may later move to Test/UAT/Production.

### 4. SCI iFlow Upload Develop

File:

```text
.github/workflows/develop-upload-on-merge.yml
```

Runs when code is pushed or merged to `develop`.

What it does:

1. Resolves `SCI_IFLOW_ID`.
2. Resolves develop environment `SCI_PACKAGE_ID`.
3. Validates `PIPER_APISERVICEKEY`.
4. Packages the iFlow.
5. Installs Piper.
6. Uploads the iFlow to the develop CPI package.
7. Deploys the iFlow.
8. Removes sensitive/generated files.

### 5. Validate Template

File:

```text
.github/workflows/validate-template.yml
```

Runs on PRs to `main` or `develop`.

It validates:

- Shell script syntax.
- Required workflow files exist.
- Sensitive generated files such as `serviceKey.json` and zip files are not committed.

## Pull request expectations

Every PR should clearly explain:

### Added

Mention new files, mappings, scripts, parameters, channels, or logic.

### Updated

Mention changed mappings, scripts, routing, endpoints, parameters, error handling, or workflows.

### Removed

Mention deleted or disabled files, channels, scripts, parameters, or unused logic.

### Environment movement

Explain what will happen in:

| Environment | Expected action |
|---|---|
| Sandbox | Feature branch upload/deploy for developer testing. |
| Develop | Auto upload/deploy after PR merge to `develop`. |
| Test/UAT | Promote release branch/tag using your release process. |
| Production | Controlled deployment after approval. |

## Important files

| File | Purpose |
|---|---|
| `.github/pull_request_template.md` | Standard PR description and release checklist. |
| `.github/workflows/feature-download.yml` | Download iFlow from CPI into feature branch. |
| `.github/workflows/feature-upload.yml` | Upload feature branch iFlow to sandbox. |
| `.github/workflows/deployment-plan.yml` | Auto-create PR deployment plan. |
| `.github/workflows/develop-upload-on-merge.yml` | Upload/deploy merged develop version. |
| `.github/workflows/validate-template.yml` | Validate template safety. |
| `.github/CODEOWNERS` | Ownership review template. |
| `.gitignore` | Prevents committing generated and sensitive files. |
| `docs/REPOSITORY_SETUP.md` | Setup guide for new repositories. |
| `docs/BRANCHING_AND_RELEASE.md` | Branching and release process. |
| `docs/CHANGE_IMPACT_GUIDE.md` | Guide for documenting added/updated/removed changes. |
| `docs/OPERATIONS_RUNBOOK.md` | Troubleshooting and operations guide. |
| `SECURITY.md` | Security and secret handling policy. |
| `CHANGELOG.md` | Change history. |

## First-time setup from this template

1. Open this template repository in GitHub.
2. Go to **Settings > General**.
3. Enable **Template repository**.
4. Click **Use this template**.
5. Create a new repository using the naming convention.
6. Create required repository variables.
7. Create required secrets.
8. Create `develop` environment.
9. Add develop environment variable `SCI_PACKAGE_ID`.
10. Create `develop` branch.
11. Create `feature/initial-download` branch.
12. Run **SCI iFlow Download Feature** from the feature branch.
13. Review downloaded iFlow structure.
14. Run **SCI iFlow Upload Feature** for sandbox testing.
15. Raise PR from `feature/initial-download` to `develop`.
16. Review the automatic deployment plan comment.
17. Merge to `develop` after approval.

## What not to commit

Never commit:

- `serviceKey.json`
- `.zip` artifacts
- BTP service keys
- CPI passwords or credentials
- Private keys
- Production payloads with sensitive data
- Temporary download folders

## Recommended branch protection

For `main` and `develop`:

- Require pull request before merge.
- Require at least one approval.
- Require CODEOWNERS review.
- Require status checks to pass.
- Require conversation resolution.
- Disable force push.
- Disable branch deletion.

## More documentation

- [Repository setup guide](docs/REPOSITORY_SETUP.md)
- [Branching and release guide](docs/BRANCHING_AND_RELEASE.md)
- [Change impact guide](docs/CHANGE_IMPACT_GUIDE.md)
- [Operations runbook](docs/OPERATIONS_RUNBOOK.md)
- [Security policy](SECURITY.md)
- [Changelog](CHANGELOG.md)
