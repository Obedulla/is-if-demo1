# Branching and Release Guide

## Branches

| Branch | Purpose |
|---|---|
| `main` | Template baseline or protected production baseline. |
| `develop` | Integrated development branch. Push/merge here triggers develop upload. |
| `feature/*` | Developer feature branches. Download/upload workflows are allowed here. |
| `release/*` | Optional release preparation branch. |
| `hotfix/*` | Optional urgent production fix branch. |

## Standard development flow

1. Create branch from `develop`:

   ```bash
   git checkout develop
   git pull
   git checkout -b feature/<ticket-or-change-name>
   ```

2. Run **SCI iFlow Download Feature** from the feature branch if the latest CPI version is required.
3. Make changes to the iFlow.
4. Run **SCI iFlow Upload Feature** for sandbox testing.
5. Create PR from `feature/*` to `develop`.
6. After approval, merge to `develop`.
7. The develop upload workflow runs automatically.

## Recommended branch protection

For `main` and `develop`:

- Require pull request before merge.
- Require at least one approval.
- Require CODEOWNERS review.
- Require status checks to pass.
- Restrict force pushes.
- Restrict branch deletion.
- Require conversation resolution before merge.

## Release recommendation

For production release, create a release branch or tag from a tested `develop` commit. Use environment-specific GitHub Environments such as `test`, `uat`, and `prod` with required approvals before deployment.
