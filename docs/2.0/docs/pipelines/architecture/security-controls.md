# Controls

Pipelines employs a defense-in-depth approach to secure workflows across both GitHub and GitLab platforms. This document outlines the controls Pipelines uses to ensure that only infrastructure written in code and approved by a reviewer can be deployed to your cloud environments (e.g. AWS accounts).

## Least privilege principle

Pipelines adheres to the principle of least privilege, granting only the necessary permissions for infrastructure actions using the context of a pull request or push to the deploy branch to determine the environment(s) to authenticate to, and how to authenticate to them.

## Platform-Specific Access Controls

import Tabs from "@theme/Tabs"
import TabItem from "@theme/TabItem"

<Tabs groupId="platform">
<TabItem value="github" label="GitHub" default>

- The credentials assumed via OIDC (e.g. STS Tokens for AWS IAM Roles) when pull requests are opened or updated are intended to have trust policies that restrict access to the repository itself and provides read-only permissions.
- The credentials assumed via OIDC when pull requests are merged into the deploy branch (e.g. `main`) are intended to have trust policies that limiting access to the repository's deploy branch and granting write permissions.
- Branch protection rules can be configured to require reviews and status checks
- GitHub App or machine user authentication options available

</TabItem>
<TabItem value="gitlab" label="GitLab">

- The credentials assumed via OIDC (e.g. STS Tokens for AWS IAM Roles) when merge requests are opened or updated are intended to have trust policies that restrict access to the group itself and provides read-only permissions.
- The credentials assumed via OIDC when merge requests are merged into the deploy branch (e.g. `main`) are intended to have trust policies that limiting access to the group's deploy branch and granting write permissions.
- Protected branches can be configured to require approvals and pipeline success
- Machine user authentication required with group-level access configuration

</TabItem>
</Tabs>

## Token Strategy

<Tabs groupId="platform">
<TabItem value="github" label="GitHub" default>

### GitHub App Installation Strategy (Recommended)

No long-lived tokens are required when using the GitHub App.

### Machine Users Installation Strategy

Requires that the following tokens are created:

- `PIPELINES_READ_TOKEN`: Classic PAT with read access to required repositories
- `PIPELINES_GRUNTWORK_READ_TOKEN` (optional): Fine-grained PAT with read access to `gruntwork-io` repositories (falls back to `PIPELINES_READ_TOKEN`)
- `PIPELINES_CUSTOMER_ORG_READ_TOKEN` (optional): Fine-grained PAT with read access to customer organization repositories (falls back to `PIPELINES_READ_TOKEN`)
- `INFRA_ROOT_WRITE_TOKEN`: Fine-grained PAT with read/write access to infrastructure repositories
- `ORG_REPO_ADMIN_TOKEN`: Fine-grained PAT with admin access for repository management

See [Setup via Machine Users](/2.0/docs/pipelines/installation/viamachineusers) for more details.

</TabItem>
<TabItem value="gitlab" label="GitLab">

Requires that the following tokens are created:

- `PIPELINES_GITLAB_TOKEN`: A GitLab access token with `api` scope
- `PIPELINES_GITLAB_READ_TOKEN`: A GitLab access token with `read_repository` scope

See [Setup via Machine Users](/2.0/docs/pipelines/installation/viamachineusers) for more details.

Pipelines will also require access to Gruntwork's GitHub repositories, however those tokens are generated at runtime via the Gruntwork Developer Portal.

These Gruntwork GitHub access tokens are short-lived, expiring one hour after they are issued. Every job that needs one obtains its own token from that job's OIDC identity, rather than inheriting a token issued once at the start of the pipeline, so pipelines that run for longer than an hour are not affected by token expiry.

If you set `PIPELINES_GRUNTWORK_READ_TOKEN` yourself as a CI/CD variable, Pipelines uses your token as-is and never replaces it. In that case the token's lifetime is entirely up to you.

</TabItem>
</Tabs>

## Limiting write tokens to the deploy branch

When Pipelines authenticates with the Gruntwork.io GitHub App, each run gets its GitHub tokens from the Gruntwork Developer Portal. Three of those tokens can write:

| Token | Repositories | What it is for |
| --- | --- | --- |
| `infra-root-write` | The `infrastructure-live-root` repository | Account Factory commits and pull requests |
| `org-repo-admin` | Every repository the GitHub App can access | Creating and configuring delegated repositories |
| `propose-infra-change` | The repository the run is in | Opening pull requests, for example from drift detection |

The **Limit non-deploy branch token permissions** setting controls which runs get them. With the setting on, the Gruntwork Developer Portal issues these tokens only to runs on the deploy branch that were started by a push, a manual dispatch, a schedule or a repository dispatch. Pull request runs, and runs on any other branch, get read tokens and a token that can comment on pull requests. With the setting off, every run that requests these tokens gets them, including pull request runs.

A plan runs code from the branch it plans, so a pull request run can use any token it is given. Turning the setting on means that write access to GitHub needs a merge to the deploy branch, not only the ability to push a branch.

### Turning the setting on

Designated administrators set this in the [GitHub App section](https://app.gruntwork.io/account?scroll_to=github-app) of the Gruntwork Developer Portal. New organizations have the setting on by default.

1. Update the Pipelines workflows in every repository, `infrastructure-live-root` and delegated repositories alike. Older workflow versions fail pull request runs when the setting is on.
2. Follow [Adding Branch Protection to a GitHub Repository](/2.0/docs/pipelines/installation/branch-protection) for the deploy branch of each of those repositories, including **Require review from code owners**.
3. Set **Deploy Branch** to the same branch as [`deploy_branch_name`](/2.0/reference/pipelines/configurations-as-code/api#deploy_branch_name) in your Pipelines configuration. One deploy branch applies to every repository in the organization.
4. Turn on **Limit non-deploy branch token permissions**.

### What changes for pull request runs

- A withheld token is empty, and the run logs the reason. Pipelines does not fall back to the `INFRA_ROOT_WRITE_TOKEN`, `ORG_REPO_ADMIN_TOKEN` or `PR_CREATE_TOKEN` secrets for a withheld token.
- Custom `pre-provision-new-account` and `post-provision-new-account` actions receive an empty `INFRA_ROOT_WRITE_TOKEN`.
- Drift detection must run from the deploy branch, because it opens a pull request.

## Cloud Authentication

Pipelines supports multiple different authentication methods for different cloud providers, and will use the appropriate method based on the context of the pull request or push to the deploy branch.

To learn more about how Pipelines authenticates to the cloud, read the [Cloud Authentication](/2.0/docs/pipelines/concepts/cloud-auth/index.md) documentation.

## Trust boundaries

A critical aspect of Pipelines' architecture is understanding its trust model. Since Pipelines runs within a CI/CD system, it has privileged access to your infrastructure resources (e.g. AWS accounts, VPCs, EC2 instances, etc.).

Anyone with the ability to edit code in the `main` branch of your repositories inherently has the authority to make corresponding changes in your infrastructure resources. For GitHub tokens, this is the boundary only when [write tokens are limited to the deploy branch](#limiting-write-tokens-to-the-deploy-branch). For this reason, it is important to follow the [Repository Access](/2.0/docs/pipelines/installation/viamachineusers#repository-access) guidelines to ensure appropriate access control.
