---
title: "IAM Role for GitHub Actions"
hide_title: true
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';
import VersionBadge from '../../../../../src/components/VersionBadge.tsx';
import { HclListItem, HclListItemDescription, HclListItemTypeDetails, HclListItemDefaultValue, HclGeneralListItem } from '../../../../../src/components/HclListItem.tsx';
import { ModuleUsage } from "../../../../../src/components/ModuleUsage";

<VersionBadge repoTitle="Security Modules" version=".1.11.0" lastModifiedVersion="1.8.0"/>

# IAM Role for GitHub Actions

<a href="https://github.com/gruntwork-io/terraform-aws-security/tree/v.1.11.0/modules/github-actions-iam-role" className="link-button" title="View the source code for this module in GitHub.">View Source</a>

<a href="https://github.com/gruntwork-io/terraform-aws-security/releases/tag/v1.8.0" className="link-button" title="Release notes for only versions which impacted this module.">Release Notes</a>

This Terraform module can be used to create Assume Role policies and IAM Roles such that they can be used with
GitHub Actions. This requires you to provision an IAM OpenID Connect Provider for GitHub Actions in your account. By
using OpenID Connect, GitHub Actions can directly exchange credentials to access AWS without having to store and provide
GitHub with permanent AWS access credentials. This is useful to prevent credential leaks from progressing undetected.

You can either use the
[account-baseline-app](https://github.com/gruntwork-io/terraform-aws-service-catalog/tree/main/modules/landingzone/account-baseline-app)
or
[account-baseline-security](https://github.com/gruntwork-io/terraform-aws-service-catalog/tree/main/modules/landingzone/account-baseline-security)
modules (setting `enable_github_actions_access = true`) or by adding the following resource to your Terraform module:

```hcl
resource "aws_iam_openid_connect_provider" "github_actions" {
  url             = "https://token.actions.githubusercontent.com"
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = [data.tls_certificate.oidc_thumbprint.certificates[0].sha1_fingerprint]
}

data "tls_certificate" "oidc_thumbprint" {
  url = "https://token.actions.githubusercontent.com"
}
```

## Creating the IAM Role

```hcl
module "iam_role" {
  # Update <VERSION> with latest version of the module
  source = "git::git@github.com:gruntwork-io/terraform-aws-security.git//modules/github-actions-iam-role?ref=<VERSION>"

  github_actions_openid_connect_provider_arn = aws_iam_openid_connect_provider.github_actions.arn
  github_actions_openid_connect_provider_url = aws_iam_openid_connect_provider.github_actions.url

  allowed_sources = {
    "gruntwork-io/terraform-aws-security" = ["main"]
  }

  iam_role_name                  = "example-iam-role"
  permitted_full_access_services = ["ec2"]
}
```

## Security Considerations

The above example will configure the IAM role `example-iam-role` such that it is available to be assumed by GitHub
Actions if it is run from the `main` branch of the `gruntwork-io/terraform-aws-security` repository. The IAM role would then
have the ability to call any API in the `ec2` namespace.

You can further customize the IAM role using the following variables:

*   `permitted_full_access_services`: List of AWS services that the IAM role will have full access to (set to
    `SERVICE_NAME:*`).
*   `iam_policy`: IAM policy statements that should be directly attached (inline) to the IAM role.
*   `iam_policy_arns`: List of IAM Policy ARNs that should be attached to the IAM role.
*   `iam_customer_managed_policy_names`: List of customer managed IAM policies that should be attached to the IAM role.
*   `iam_aws_managed_policy_names`: List of AWS managed IAM policies that should be attached to the IAM role.

Extend the `allowed_sources` map if you want to allow additional repositories or branches. For example, if you want to
allow the `dev` branch on `terraform-aws-security`, as well as the `main` branch from `terraform-aws-service-catalog`:

```hcl
module "iam_role" {
  # Update <VERSION> with latest version of the module
  source = "git::git@github.com:gruntwork-io/terraform-aws-security.git//modules/github-actions-iam-role?ref=<VERSION>"

  github_actions_openid_connect_provider_arn = aws_iam_openid_connect_provider.github_actions.arn
  github_actions_openid_connect_provider_url = aws_iam_openid_connect_provider.github_actions.url

  allowed_sources = {
    "gruntwork-io/terraform-aws-security"              = ["main", "dev"]
    "gruntwork-io/terraform-aws-service-catalog" = ["main"]
  }

  iam_role_name                  = "example-iam-role"
  permitted_full_access_services = ["ec2"]
}
```

You can also use the module to only manage the assume role policy. This is useful if you want more control over the IAM
role creation. For example:

```hcl
module "assume_role_policy" {
  # Update <VERSION> with latest version of the module
  source = "git::git@github.com:gruntwork-io/terraform-aws-security.git//modules/github-actions-iam-role?ref=<VERSION>"

  github_actions_openid_connect_provider_arn = aws_iam_openid_connect_provider.github_actions.arn
  github_actions_openid_connect_provider_url = aws_iam_openid_connect_provider.github_actions.url

  allowed_sources = {
    "gruntwork-io/terraform-aws-security"        = ["main", "dev"]
    "gruntwork-io/terraform-aws-service-catalog" = ["main"]
  }

  create_iam_role = false
}

resource "aws_iam_role" "example" {
  name               = "example-iam-role"
  assume_role_policy = module.assume_role_policy.assume_role_policy_json
}
```

## Trusting tags, environments and pull requests

`allowed_sources` is a shorthand for branches: each value is turned into the subject claim
`repo:<key>:ref:refs/heads/<branch>`.

GitHub Actions has many other subject claims, such as a workflow triggered by a tag push that uses
`repo:<org>/<repo>:ref:refs/tags/<tag>`, one running against a named environment that uses
`repo:<org>/<repo>:environment:<name>`, and one triggered by a pull request that uses `repo:<org>/<repo>:pull_request`.

To trust one or more of thse, use `allowed_source_claims`. This var is keyed exactly like `allowed_sources`, and each
value is the part of the subject claim that comes after `repo:<key>:`. The module adds the prefix for you, so a key using the
immutable ID format carries through here too. Both variables feed the same `sub` condition, so you can mix them:

```hcl
module "iam_role" {
  source = "git::git@github.com:gruntwork-io/terraform-aws-security.git//modules/github-actions-iam-role?ref=<VERSION>"

  github_actions_openid_connect_provider_arn = aws_iam_openid_connect_provider.github_actions.arn
  github_actions_openid_connect_provider_url = aws_iam_openid_connect_provider.github_actions.url

  # Plan runs on the main branch...
  allowed_sources = {
    "acmecorp/infra-live" = ["main"]
  }

  # ...but deploys only from a tag push or the "prod" environment.
  allowed_source_claims = {
    "acmecorp/infra-live" = ["ref:refs/tags/v*", "environment:prod"]
  }

  # Required because "ref:refs/tags/v*" contains a wildcard.
  allowed_sources_condition_operator = "StringLike"

  iam_role_name                  = "example-iam-role"
  permitted_full_access_services = ["ec2"]
}
```

That role trusts three subjects:

```
repo:acmecorp/infra-live:ref:refs/heads/main
repo:acmecorp/infra-live:ref:refs/tags/v*
repo:acmecorp/infra-live:environment:prod
```

With this method, be aware of the following:

*   Wildcards in `allowed_source_claims` need `allowed_sources_condition_operator = "StringLike"`, exactly as they do
    in `allowed_sources`. Under the default `StringEquals`, `*` is matched literally and the condition silently never
    grants anything, so the module fails the plan with a precondition error instead.
*   Don't repeat the `repo:<key>:` prefix in a value; use `"ref:refs/tags/v1.0.0"` and not
    `"repo:acmecorp/infra-live:ref:refs/tags/v1.0.0"`.

`allowed_source_claims` can be used on its own, with no `allowed_sources` at all, if the role should only ever be
assumed by tag- or environment-scoped runs. See [GitHub's list of example subject
claims](https://docs.github.com/en/actions/concepts/security/openid-connect#example-subject-claims) for everything
you can put here.

## Immutable subject claims (protecting against repo recycling)

GitHub Actions OIDC lets a repository opt in to embedding numeric, immutable owner/repo IDs in the `sub` claim
(`repo:org@owner_id/repo-name@repo_id:...`) instead of just names (`repo:org/repo-name:...`). This closes a gap
where a repository is deleted and a new, unrelated repository is created under the same name: with the name-only
claim, the new repository would inherit trust intended for the old one. See the [GitHub changelog
post](https://github.blog/changelog/2026-04-23-immutable-subject-claims-for-github-actions-oidc-tokens/) for
details on enabling this on the GitHub side.

**After July 15, 2026, you can only opt in to immutable subject claims on repositories that already existed
before that date.**

Once a repository has opted in, switch its key in `allowed_sources` from `"org/repo-name"` to
`"org@owner_id/repo-name@repo_id"`:

```hcl
module "iam_role" {
  # Update <VERSION> with latest version of the module
  source = "git::git@github.com:gruntwork-io/terraform-aws-security.git//modules/github-actions-iam-role?ref=<VERSION>"

  github_actions_openid_connect_provider_arn = aws_iam_openid_connect_provider.github_actions.arn
  github_actions_openid_connect_provider_url = aws_iam_openid_connect_provider.github_actions.url

  allowed_sources = {
    # This repo has opted in to immutable subject claims, so its key uses the org@owner_id/repo-name@repo_id format.
    "gruntwork-io@1816772/terraform-aws-security@22069063" = ["main"]
    # This repo hasn't opted in yet, so it keeps the name-only format.
    "gruntwork-io/terraform-aws-service-catalog" = ["main"]
  }

  iam_role_name                  = "example-iam-role"
  permitted_full_access_services = ["ec2"]
}
```

Only repos that have opted in need the `@owner_id`/`@repo_id` suffixes; every other key keeps the name-only
format, and a mix of both formats in the same `allowed_sources` map is fine. The module builds the exact numeric
ID into the policy condition for any key that includes it, so migrating a repo is a one-line change to its key --
it doesn't add new repos or branches, it only changes the claim format used for that entry.

You can look up the numeric owner/repo IDs for a repository with the [GitHub CLI](https://cli.github.com/):

```bash
gh api repos/{owner}/{repo} --jq '{owner_id: .owner.id, repo_id: .id}'
```

This works whether the owner is an organization or a personal account, so there's no separate lookup needed for
either case.

## Using created IAM Role in GitHub Actions Workflow

To use the created IAM role in your GitHub Actions Workflow, you need to configure the following:

1.  Attach permissions to write `id-token` at the workflow or job level. To add this permission, add the following as a
    top level key, or under the `job`:

    permissions:
    id-token: write

2.  Add the `aws-actions/configure-aws-credentials` to your step. This retrieves a JWT from the GitHub OIDC provider,
    and then requests an access token from AWS. For more information, see the [AWS
    documentation](https://github.com/aws-actions/configure-aws-credentials).

```yaml
       - name: configure aws credentials
         uses: aws-actions/configure-aws-credentials@master
         with:
           role-to-assume: IAM_ROLE_ARN_OUTPUT_OF_MODULE
           role-session-name: ANY_CUSTOM_SESSION_NAME
           aws-region: DEFAULT_REGION_TO_USE
```

With these two settings, your GitHub Action should now be able to assume the IAM role you created in this module. The
following is a full GitHub Action Workflow example that lists EC2 instances on every push:

```yaml
# Sample workflow to access AWS resources when workflow is tied to branch
name: AWS example workflow
on:
  push
permissions:
  id-token: write
jobs:
  ReadEC2Instances:
    runs-on: ubuntu-latest
    steps:
      - name: configure aws credentials
        uses: aws-actions/configure-aws-credentials@master
        with:
          role-to-assume: IAM_ROLE_ARN_OUTPUT_OF_MODULE
          role-session-name: ANY_CUSTOM_SESSION_NAME
          aws-region: us-east-1
      - name: Whoami?
        run: |
          aws sts get-caller-identity
      - name: Read EC2 Instances
        run: |
          aws ec2 describe-instances
```

## Sample Usage

<Tabs>
<TabItem value="terraform" label="Terraform" default>

```hcl title="main.tf"

# ------------------------------------------------------------------------------------------------------
# DEPLOY GRUNTWORK'S GITHUB-ACTIONS-IAM-ROLE MODULE
# ------------------------------------------------------------------------------------------------------

module "github_actions_iam_role" {

  source = "git::git@github.com:gruntwork-io/terraform-aws-security.git//modules/github-actions-iam-role?ref=v.1.11.0"

  # ----------------------------------------------------------------------------------------------------
  # OPTIONAL VARIABLES
  # ----------------------------------------------------------------------------------------------------

  # List of additional thumbprints for the OIDC provider.
  additional_thumbprints = null

  # Map of github repositories to the list of additional subject claims that are allowed to assume the IAM role. The
  # keys use exactly the same format as var.allowed_sources (name-only or immutable owner/repo IDs), and each value is
  # the portion of the OIDC token's "sub" claim that follows "repo:<key>:". Use this for any trust that the branch
  # shorthand in var.allowed_sources can't express, for example:
  #   - "ref:refs/tags/v1.0.0" or "ref:refs/tags/*" for workflows triggered by a tag push.
  #   - "environment:prod" for workflows running against a named GitHub Actions environment.
  #   - "pull_request" for workflows triggered by a pull request.
  # Do not include the "repo:<key>:" prefix in the value; this module adds it. Entries here are merged with the ones
  # built from var.allowed_sources into the same "sub" condition, and wildcards ("*") require
  # var.allowed_sources_condition_operator to be "StringLike" just as they do there. See
  # https://docs.github.com/en/actions/concepts/security/openid-connect#example-subject-claims for the full list of
  # subject claim formats GitHub can issue.
  #
  allowed_source_claims = {}

  # Map of github repositories to the list of branches that are allowed to assume the IAM role. Each key can be
  # encoded in one of two formats:
  #   - "org/repo-name" (e.g., acmecorp/infra-live) - the standard, name-only format.
  #   - "org@owner_id/repo-name@repo_id" (e.g., acmecorp@12345/infra-live@67890) - GitHub's
  #     immutable subject-claim format, using the numeric, immutable owner/repo IDs instead of names. Use this
  #     format only for repositories that have opted in to immutable subject claims for Actions OIDC tokens - see
  #     https://github.blog/changelog/2026-04-23-immutable-subject-claims-for-github-actions-oidc-tokens/. You can
  #     look up the numeric IDs for a repository with:
  #       gh api repos/{owner}/{repo} --jq '{owner_id: .owner.id, repo_id: .id}'
  # A mix of both formats across different keys is fine; each key's format only affects that key's own entry.
  # Wildcards ("*") are allowed in the names and in place of the numeric IDs (e.g.
  # "acmecorp@12345/infra-*" or "acmecorp@12345/infra-*@*"), for use with a
  # StringLike condition operator (see var.allowed_sources_condition_operator).
  # This variable only covers branches. To trust workflows triggered by anything else (e.g., tags, named environments,
  # pull requests) use var.allowed_source_claims. At least one of the two variables must be set.
  #
  allowed_sources = {}

  # The string operator to use when evaluating the AWS IAM condition for
  # determining which GitHub repos are allowed to assume the IAM role. Examples:
  # StringEquals, StringLike, etc.
  allowed_sources_condition_operator = "StringEquals"

  # Whether to create the IAM role and attach permissions for GitHub Actions to
  # assume.
  create_iam_role = true

  # Flag to enable/disable the creation of the GitHub OIDC provider.
  create_oidc_provider = false

  # The name to use for the custom inline IAM policy that is attached to the
  # Role/Group when var.iam_policy is configured.
  custom_iam_policy_name = "GrantCustomIAMPolicy"

  # ARN of the OpenID Connect Provider provisioned for GitHub Actions.
  github_actions_openid_connect_provider_arn = ""

  # URL of the OpenID Connect Provider provisioned for GitHub Actions.
  github_actions_openid_connect_provider_url = ""

  # A list of IAM AWS Managed Policy names to attach to the group.
  iam_aws_managed_policy_names = null

  # A list of IAM AWS Customer Managed policy names to attach to the group.
  iam_customer_managed_policy_names = null

  # An object defining the IAM policy statements that should be attached
  # directly to the IAM role/group. The input is a map of objects where the map
  # keys are SIDs for IAM policy statements, and the object fields are the
  # resources, actions, and the effect of the statement.
  iam_policy = {}

  # A list of policies (by ARN) to attach to this group.
  iam_policy_arns = null

  # The name of an IAM role to create. Required when var.create_iam_role is
  # true.
  iam_role_name = null

  # Path to the role. See IAM Identifiers for more information:
  # https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html.
  iam_role_path = null

  # The ARN of the policy that is used to set the permissions boundary for the
  # IAM role.
  iam_role_permissions_boundary = null

  # The maximum allowable session duration, in seconds, for the credentials you
  # get when assuming the IAM roles created by this module.
  max_session_duration = 43200

  # A list of AWS services for which the IAM role will receive full permissions.
  # See
  # https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_actions-resources-contextkeys.html
  # to find the service name. For example, to grant developers access only to
  # EC2 and Amazon Machine Learning, use the value ["ec2","machinelearning"].
  permitted_full_access_services = []

  # A map of tags to apply to the IAM role.
  tags = {}

}


```

</TabItem>
<TabItem value="terragrunt" label="Terragrunt" default>

```hcl title="terragrunt.hcl"

# ------------------------------------------------------------------------------------------------------
# DEPLOY GRUNTWORK'S GITHUB-ACTIONS-IAM-ROLE MODULE
# ------------------------------------------------------------------------------------------------------

terraform {
  source = "git::git@github.com:gruntwork-io/terraform-aws-security.git//modules/github-actions-iam-role?ref=v.1.11.0"
}

inputs = {

  # ----------------------------------------------------------------------------------------------------
  # OPTIONAL VARIABLES
  # ----------------------------------------------------------------------------------------------------

  # List of additional thumbprints for the OIDC provider.
  additional_thumbprints = null

  # Map of github repositories to the list of additional subject claims that are allowed to assume the IAM role. The
  # keys use exactly the same format as var.allowed_sources (name-only or immutable owner/repo IDs), and each value is
  # the portion of the OIDC token's "sub" claim that follows "repo:<key>:". Use this for any trust that the branch
  # shorthand in var.allowed_sources can't express, for example:
  #   - "ref:refs/tags/v1.0.0" or "ref:refs/tags/*" for workflows triggered by a tag push.
  #   - "environment:prod" for workflows running against a named GitHub Actions environment.
  #   - "pull_request" for workflows triggered by a pull request.
  # Do not include the "repo:<key>:" prefix in the value; this module adds it. Entries here are merged with the ones
  # built from var.allowed_sources into the same "sub" condition, and wildcards ("*") require
  # var.allowed_sources_condition_operator to be "StringLike" just as they do there. See
  # https://docs.github.com/en/actions/concepts/security/openid-connect#example-subject-claims for the full list of
  # subject claim formats GitHub can issue.
  #
  allowed_source_claims = {}

  # Map of github repositories to the list of branches that are allowed to assume the IAM role. Each key can be
  # encoded in one of two formats:
  #   - "org/repo-name" (e.g., acmecorp/infra-live) - the standard, name-only format.
  #   - "org@owner_id/repo-name@repo_id" (e.g., acmecorp@12345/infra-live@67890) - GitHub's
  #     immutable subject-claim format, using the numeric, immutable owner/repo IDs instead of names. Use this
  #     format only for repositories that have opted in to immutable subject claims for Actions OIDC tokens - see
  #     https://github.blog/changelog/2026-04-23-immutable-subject-claims-for-github-actions-oidc-tokens/. You can
  #     look up the numeric IDs for a repository with:
  #       gh api repos/{owner}/{repo} --jq '{owner_id: .owner.id, repo_id: .id}'
  # A mix of both formats across different keys is fine; each key's format only affects that key's own entry.
  # Wildcards ("*") are allowed in the names and in place of the numeric IDs (e.g.
  # "acmecorp@12345/infra-*" or "acmecorp@12345/infra-*@*"), for use with a
  # StringLike condition operator (see var.allowed_sources_condition_operator).
  # This variable only covers branches. To trust workflows triggered by anything else (e.g., tags, named environments,
  # pull requests) use var.allowed_source_claims. At least one of the two variables must be set.
  #
  allowed_sources = {}

  # The string operator to use when evaluating the AWS IAM condition for
  # determining which GitHub repos are allowed to assume the IAM role. Examples:
  # StringEquals, StringLike, etc.
  allowed_sources_condition_operator = "StringEquals"

  # Whether to create the IAM role and attach permissions for GitHub Actions to
  # assume.
  create_iam_role = true

  # Flag to enable/disable the creation of the GitHub OIDC provider.
  create_oidc_provider = false

  # The name to use for the custom inline IAM policy that is attached to the
  # Role/Group when var.iam_policy is configured.
  custom_iam_policy_name = "GrantCustomIAMPolicy"

  # ARN of the OpenID Connect Provider provisioned for GitHub Actions.
  github_actions_openid_connect_provider_arn = ""

  # URL of the OpenID Connect Provider provisioned for GitHub Actions.
  github_actions_openid_connect_provider_url = ""

  # A list of IAM AWS Managed Policy names to attach to the group.
  iam_aws_managed_policy_names = null

  # A list of IAM AWS Customer Managed policy names to attach to the group.
  iam_customer_managed_policy_names = null

  # An object defining the IAM policy statements that should be attached
  # directly to the IAM role/group. The input is a map of objects where the map
  # keys are SIDs for IAM policy statements, and the object fields are the
  # resources, actions, and the effect of the statement.
  iam_policy = {}

  # A list of policies (by ARN) to attach to this group.
  iam_policy_arns = null

  # The name of an IAM role to create. Required when var.create_iam_role is
  # true.
  iam_role_name = null

  # Path to the role. See IAM Identifiers for more information:
  # https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html.
  iam_role_path = null

  # The ARN of the policy that is used to set the permissions boundary for the
  # IAM role.
  iam_role_permissions_boundary = null

  # The maximum allowable session duration, in seconds, for the credentials you
  # get when assuming the IAM roles created by this module.
  max_session_duration = 43200

  # A list of AWS services for which the IAM role will receive full permissions.
  # See
  # https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_actions-resources-contextkeys.html
  # to find the service name. For example, to grant developers access only to
  # EC2 and Amazon Machine Learning, use the value ["ec2","machinelearning"].
  permitted_full_access_services = []

  # A map of tags to apply to the IAM role.
  tags = {}

}


```

</TabItem>
</Tabs>




## Reference

<Tabs>
<TabItem value="inputs" label="Inputs" default>

### Optional

<HclListItem name="additional_thumbprints" requirement="optional" type="list(string)">
<HclListItemDescription>

List of additional thumbprints for the OIDC provider.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="null"/>
</HclListItem>

<HclListItem name="allowed_source_claims" requirement="optional" type="map(list(…))">
<HclListItemDescription>

Map of github repositories to the list of additional subject claims that are allowed to assume the IAM role. The
keys use exactly the same format as <a href="#allowed_sources"><code>allowed_sources</code></a> (name-only or immutable owner/repo IDs), and each value is
the portion of the OIDC token's 'sub' claim that follows 'repo:&lt;key>:'. Use this for any trust that the branch
shorthand in <a href="#allowed_sources"><code>allowed_sources</code></a> can't express, for example:
  - 'ref:refs/tags/v1.0.0' or 'ref:refs/tags/*' for workflows triggered by a tag push.
  - 'environment:prod' for workflows running against a named GitHub Actions environment.
  - 'pull_request' for workflows triggered by a pull request.
Do not include the 'repo:&lt;key>:' prefix in the value; this module adds it. Entries here are merged with the ones
built from <a href="#allowed_sources"><code>allowed_sources</code></a> into the same 'sub' condition, and wildcards ('*') require
<a href="#allowed_sources_condition_operator"><code>allowed_sources_condition_operator</code></a> to be 'StringLike' just as they do there. See
https://docs.github.com/en/actions/concepts/security/openid-connect#example-subject-claims for the full list of
subject claim formats GitHub can issue.


</HclListItemDescription>
<HclListItemTypeDetails>

```hcl
map(list(string))
```

</HclListItemTypeDetails>
<HclListItemDefaultValue defaultValue="{}"/>
</HclListItem>

<HclListItem name="allowed_sources" requirement="optional" type="map(list(…))">
<HclListItemDescription>

Map of github repositories to the list of branches that are allowed to assume the IAM role. Each key can be
encoded in one of two formats:
  - 'org/repo-name' (e.g., acmecorp/infra-live) - the standard, name-only format.
  - 'org@owner_id/repo-name@repo_id' (e.g., acmecorp@12345/infra-live@67890) - GitHub's
    immutable subject-claim format, using the numeric, immutable owner/repo IDs instead of names. Use this
    format only for repositories that have opted in to immutable subject claims for Actions OIDC tokens - see
    https://github.blog/changelog/2026-04-23-immutable-subject-claims-for-github-actions-oidc-tokens/. You can
    look up the numeric IDs for a repository with:
      gh api repos/&#123;owner&#125;/&#123;repo&#125; --jq '&#123;owner_id: .owner.id, repo_id: .id&#125;'
A mix of both formats across different keys is fine; each key's format only affects that key's own entry.
Wildcards ('*') are allowed in the names and in place of the numeric IDs (e.g.
'acmecorp@12345/infra-*' or 'acmecorp@12345/infra-*@*'), for use with a
StringLike condition operator (see <a href="#allowed_sources_condition_operator"><code>allowed_sources_condition_operator</code></a>).
This variable only covers branches. To trust workflows triggered by anything else (e.g., tags, named environments,
pull requests) use <a href="#allowed_source_claims"><code>allowed_source_claims</code></a>. At least one of the two variables must be set.


</HclListItemDescription>
<HclListItemTypeDetails>

```hcl
map(list(string))
```

</HclListItemTypeDetails>
<HclListItemDefaultValue defaultValue="{}"/>
</HclListItem>

<HclListItem name="allowed_sources_condition_operator" requirement="optional" type="string">
<HclListItemDescription>

The string operator to use when evaluating the AWS IAM condition for determining which GitHub repos are allowed to assume the IAM role. Examples: StringEquals, StringLike, etc.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="&quot;StringEquals&quot;"/>
</HclListItem>

<HclListItem name="create_iam_role" requirement="optional" type="bool">
<HclListItemDescription>

Whether to create the IAM role and attach permissions for GitHub Actions to assume.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="true"/>
</HclListItem>

<HclListItem name="create_oidc_provider" requirement="optional" type="bool">
<HclListItemDescription>

Flag to enable/disable the creation of the GitHub OIDC provider.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="false"/>
</HclListItem>

<HclListItem name="custom_iam_policy_name" requirement="optional" type="string">
<HclListItemDescription>

The name to use for the custom inline IAM policy that is attached to the Role/Group when <a href="#iam_policy"><code>iam_policy</code></a> is configured.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="&quot;GrantCustomIAMPolicy&quot;"/>
</HclListItem>

<HclListItem name="github_actions_openid_connect_provider_arn" requirement="optional" type="string">
<HclListItemDescription>

ARN of the OpenID Connect Provider provisioned for GitHub Actions.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="&quot;&quot;"/>
</HclListItem>

<HclListItem name="github_actions_openid_connect_provider_url" requirement="optional" type="string">
<HclListItemDescription>

URL of the OpenID Connect Provider provisioned for GitHub Actions.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="&quot;&quot;"/>
</HclListItem>

<HclListItem name="iam_aws_managed_policy_names" requirement="optional" type="list(string)">
<HclListItemDescription>

A list of IAM AWS Managed Policy names to attach to the group.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="null"/>
</HclListItem>

<HclListItem name="iam_customer_managed_policy_names" requirement="optional" type="list(string)">
<HclListItemDescription>

A list of IAM AWS Customer Managed policy names to attach to the group.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="null"/>
</HclListItem>

<HclListItem name="iam_policy" requirement="optional" type="map(object(…))">
<HclListItemDescription>

An object defining the IAM policy statements that should be attached directly to the IAM role/group. The input is a map of objects where the map keys are SIDs for IAM policy statements, and the object fields are the resources, actions, and the effect of the statement.

</HclListItemDescription>
<HclListItemTypeDetails>

```hcl
map(object({
    resources = list(string)
    actions   = list(string)
    effect    = string
  }))
```

</HclListItemTypeDetails>
<HclListItemDefaultValue defaultValue="{}"/>
<HclGeneralListItem title="Examples">
<details>
  <summary>Example</summary>


```hcl
     iam_policy = {
       S3Access = {
         actions = ["s3:*"]
         resources = ["arn:aws:s3:::mybucket"]
         effect = "Allow"
       },
       EC2Access = {
         actions = ["ec2:*"]
         resources = ["*"]
         effect = "Allow"
       }
     }

```
</details>

</HclGeneralListItem>
</HclListItem>

<HclListItem name="iam_policy_arns" requirement="optional" type="list(string)">
<HclListItemDescription>

A list of policies (by ARN) to attach to this group.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="null"/>
</HclListItem>

<HclListItem name="iam_role_name" requirement="optional" type="string">
<HclListItemDescription>

The name of an IAM role to create. Required when <a href="#create_iam_role"><code>create_iam_role</code></a> is true.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="null"/>
</HclListItem>

<HclListItem name="iam_role_path" requirement="optional" type="string">
<HclListItemDescription>

Path to the role. See IAM Identifiers for more information: https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="null"/>
</HclListItem>

<HclListItem name="iam_role_permissions_boundary" requirement="optional" type="string">
<HclListItemDescription>

The ARN of the policy that is used to set the permissions boundary for the IAM role.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="null"/>
</HclListItem>

<HclListItem name="max_session_duration" requirement="optional" type="number">
<HclListItemDescription>

The maximum allowable session duration, in seconds, for the credentials you get when assuming the IAM roles created by this module.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="43200"/>
</HclListItem>

<HclListItem name="permitted_full_access_services" requirement="optional" type="list(string)">
<HclListItemDescription>

A list of AWS services for which the IAM role will receive full permissions. See https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_actions-resources-contextkeys.html to find the service name. For example, to grant developers access only to EC2 and Amazon Machine Learning, use the value ['ec2','machinelearning'].

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="[]"/>
</HclListItem>

<HclListItem name="tags" requirement="optional" type="map(string)">
<HclListItemDescription>

A map of tags to apply to the IAM role.

</HclListItemDescription>
<HclListItemDefaultValue defaultValue="{}"/>
</HclListItem>

</TabItem>
<TabItem value="outputs" label="Outputs">

<HclListItem name="assume_role_policy_json">
<HclListItemDescription>

JSON value for IAM Role Assume Role Policy that allows GitHub Actions to inherit IAM Role.

</HclListItemDescription>
</HclListItem>

<HclListItem name="github_actions_openid_connect_provider_arn">
<HclListItemDescription>

ARN for the OIDC provider created for GitHub Actions, if <a href="#create_oidc_provider"><code>create_oidc_provider</code></a> is set to true.

</HclListItemDescription>
</HclListItem>

<HclListItem name="github_actions_openid_connect_provider_url">
<HclListItemDescription>

Url used for the OIDC provider, if <a href="#create_oidc_provider"><code>create_oidc_provider</code></a> is set to true.

</HclListItemDescription>
</HclListItem>

<HclListItem name="iam_role_arn">
<HclListItemDescription>

The ARN of the IAM role.

</HclListItemDescription>
</HclListItem>

<HclListItem name="iam_role_name">
<HclListItemDescription>

The name of the IAM role.

</HclListItemDescription>
</HclListItem>

</TabItem>
</Tabs>

<!-- ##DOCS-SOURCER-START
{
  "originalSources": [
    "https://github.com/gruntwork-io/terraform-aws-security/tree/v.1.11.0/modules/github-actions-iam-role/readme.md",
    "https://github.com/gruntwork-io/terraform-aws-security/tree/v.1.11.0/modules/github-actions-iam-role/variables.tf",
    "https://github.com/gruntwork-io/terraform-aws-security/tree/v.1.11.0/modules/github-actions-iam-role/outputs.tf"
  ],
  "sourcePlugin": "module-catalog-api",
  "hash": "850f80fab98c1fb542e30b0e64fd2b34"
}
##DOCS-SOURCER-END -->
