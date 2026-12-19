# Feature Flags

Pipelines supports optional feature flags that allow you to enable or disable specific behaviors. You can configure these flags by setting them as environment variables within your [HCL](/2.0/reference/pipelines/configurations-as-code/api#env-block) or [YAML](/2.0/reference/pipelines/configurations#env) configuration files.


## Available Flags

#### `PIPELINES_FEATURE_EXPERIMENT_ALL`
<ul>
<li>
Enables all Pipelines experiment flags.
</li>
<li>
**Default Value: Disabled**
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_AGGRESSIVE_CONSOLIDATION`
<ul>
<li>
Enables Pipelines to consolidate as many Terragrunt plan/apply changes as possible into a single `run-all` job. This leads to less duplicated work e.g. when both FileChanged and a EnvCommonChanged should trigger a plan in the same unit. When [consolidate_added_or_changed](/2.0/reference/pipelines/configurations-as-code/api#consolidate_added_or_changed) is enabled this will include Module Changed / Added jobs.

This behavior will likely become the default in a major release of Pipelines but is currently opt-in due to being a breaking change to functionality.
</li>
<li>
**Default Value in Pipelines GitHub v3/GitLab v1**: Disabled
</li>
<li>
**Default Value in Pipelines GitHub v4+/GitLab v2+**: Enabled
</li>
<li>**How to Enable**: Set to `"true"`</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_COLOCATED_FILE_UNIT_CHANGE_DETECTION`
<ul>
<li>
Enables changes to files within a Terragrunt Unit to be detected as a ModuleChanged job instead of a FileChanged job. A Terragrunt Unit is any directory excluding the root of the repository containing a `terragrunt.hcl` file.

E.g. given a repository containing the following files:
```
tags.yml
dir1/terragrunt.hcl
dir1/myvars.json
```

When this flag is enabled Pipelines will detect changes to `dir1/myvars.json` as a ModuleChanged for `dir1` and run Terragrunt Plan/Apply for this directory. While `tags.yml` will be detected as as a FileChanged event and Pipelines will run Terragrunt with [queue-include-units-reading](https://terragrunt.gruntwork.io/docs/reference/cli-options/#queue-include-units-reading) for this file.

This behavior will likely become the default in a major release of Pipelines but is currently opt-in due to being a breaking change to functionality.
</li>
<li>
**Default Value in Pipelines GitHub v3/GitLab v1**: Disabled
</li>
<li>
**Default Value in Pipelines GitHub v4+/GitLab v2+**: Enabled
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_COMMIT_AS_TOKEN_OWNER`
<ul>
<li>

Authors the commits Pipelines creates as the owner of the token that pushes them, rather than as the user who triggered the pipeline. The committer is set to the same identity. This covers Account Factory baseline commits, access control and delegated repository pull or merge requests, and Drift Detection change requests.

On GitHub:
- With the GitHub App on github.com, commits are attributed to `gruntwork-io[bot]` (`<id>+gruntwork-io[bot]@users.noreply.github.com`).
- With machine users, commits are attributed to the account that owns the token (`<id>+<login>@users.noreply.<host>`). Account Factory baseline commits use `INFRA_ROOT_WRITE_TOKEN`, Drift Detection commits use `PR_CREATE_TOKEN`, and access control and delegated repository commits use `ORG_REPO_ADMIN_TOKEN`.

On GitLab, commits use the name and commit email (or primary email, if no commit email is set) of the token's user. Account Factory baseline and Drift Detection commits use `PIPELINES_GITLAB_TOKEN`, and access control and delegated repository commits use `PIPELINES_GITLAB_ADMIN_TOKEN`. Enable this if your project uses a push rule that requires the commit author to match the pusher.

If the token owner cannot be looked up while this flag is enabled, the run fails.


</li>
<li>
**Default Value**: Disabled
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_DISABLE_PREFLIGHT_AHEAD_OF_DEPLOY_BRANCH`
<ul>
<li>
Downgrades the preflight check that prevents Pipelines from running if the current commit is behind the tip of the deploy branch to a warning.

We do not recommend enabling this feature by default as it removes the guarantee that Pipelines will apply the reviewed plan. This feature exists to unblock teams that are facing contention issues keeping branches ahead of their deploy branch - and is 'at your own risk'.

:::caution
- Pull requests behind the deploy branch are planned without the latest deploy branch changes. After merge, Pipelines applies the merged result, which can differ from the reviewed plan.
- On the deploy branch, Pipelines skips the check that the triggering commit is the latest. An older commit's apply can run after a newer one.
- `PIPELINES_FEATURE_EXPERIMENT_ALL` also enables this flag.
- When a pull request is behind the deploy branch, Pipelines shows a warning in the pull request comment instead of blocking.
:::
</li>
<li>
**Default Value**: Disabled
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_GENERATE_ALL_STACKS`
<ul>
<li>
Causes Pipelines to generate all stacks before running a plan or apply operation. This ensures that any stacks that are dependencies of units outside of the current stack or unit are available during the execution.
</li>
<li>
**Default Value**: Disabled
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_IGNORE_UNITS_WITHOUT_ENVIRONMENT`
<ul>
<li>
Causes units and files in units to no longer be detected as changes when the flag is enabled and they have no environment.

With Account Factory, new root directories will not be treated as new accounts if they do not have an environment.

When running plans and applies, units with no environment are excluded from the Terragrunt DAG.

**Note**: Adding an environment will not cause units to be detected as an added unit. You will need to also modify the units (e.g., make a whitespace change) to trigger detection.
</li>
<li>
**Default Value**: Disabled
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_IMMUTABLE_OIDC_SUBJECT_CLAIMS`
<ul>
<li>

Applies to GitHub only. During Account Factory access-control account provisioning, enables Pipelines to detect whether the delegated repository has opted in to GitHub's [immutable subject-claim format](https://github.blog/changelog/2026-04-23-immutable-subject-claims-for-github-actions-oidc-tokens/) for Actions OIDC tokens. When a repository has opted in, Pipelines passes its numeric, immutable owner/repo IDs through to the architecture-catalog templates so the vended trust policy uses the `org@owner_id/repo-name@repo_id` key format instead of the name-only `org/repo-name` format.

This is detected automatically per-repository via a GitHub API feature test — no customer action is required. Repositories that have not opted in at the GitHub level continue to receive the name-only format. GitLab has no equivalent API, so GitLab-backed repositories always use the name-only format regardless of this flag.
</li>
<li>
**Default Value**: Enabled
</li>
<li>
**How to Disable**: Set to `"false"`
</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_MINIMIZE_BLAST_RADIUS`
<ul>
<li>
Enables Terragrunt features to reduce the potential changes during a run-all. Terragrunt [queue-strict-include](https://terragrunt.gruntwork.io/docs/reference/cli-options/#queue-strict-include) and [queue-exclude-external](https://terragrunt.gruntwork.io/docs/reference/cli-options/#queue-exclude-external) are enabled by default which excludes dependencies from being planned/applied during run-all, and more closely matches the behavior of a single unit change.
</li>
<li>
**Default Value in Pipelines GitHub v3/GitLab v1**: Disabled
</li>
<li>
**Default Value in Pipelines GitHub v4+/GitLab v2+**: Enabled
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_MULTIPLE_AUTHENTICATION_PROVIDERS`
<ul>
<li>
Lets one [authentication](/2.0/reference/pipelines/configurations-as-code/api#authentication-block-attributes) block combine several providers: any or all of `aws_oidc`, `azure_oidc` and `gcp_oidc`, plus any number of `custom` blocks. Pipelines gets credentials from each and merges them for Terragrunt and for hooks. If two blocks set the same environment variable, Pipelines reports a merge conflict and fails. See [Combining providers](/2.0/docs/pipelines/concepts/cloud-auth/custom#combining-providers).

*Added in Pipelines v4.35.0 (GitHub) and v2.30.0 (GitLab)*
</li>
<li>
**Default Value**: Disabled
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_NO_TG_TF_PATH`
<ul>
<li>
Stops Pipelines from setting [TG_TF_PATH](https://docs.terragrunt.com/reference/cli/commands/run/#tf-path), which it otherwise sets to the binary named by [tf_binary](/2.0/reference/pipelines/configurations-as-code/api#tf_binary), leaving Terragrunt to resolve the OpenTofu/Terraform binary itself.

This flag takes precedence over [PIPELINES_FEATURE_EXPERIMENT_USE_MISE_EXEC_TG_WRAPPER](#pipelines_feature_experiment_use_mise_exec_tg_wrapper).
</li>
<li>
**Default Value**: Disabled
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_UNLOCK_ALL_LOCK_TABLE_FROM_REMOTE_STATE`
<ul>
<li>
Makes [Unlock All](/2.0/docs/pipelines/guides/unlock#unlocking-all-state) read each AWS unit's DynamoDB lock table name and region from the `dynamodb_table` and `region` in its `remote_state`, so lock tables with custom names are supported. Without it, Unlock All assumes every table is named `terraform-locks` and tries every region. Units without a `dynamodb_table`, or with a custom DynamoDB endpoint, are skipped with a warning. Units that fail to render fall back to `terraform-locks` in every region. Requires Terragrunt 1.0 or later.

*Added in Pipelines v4.34.0 (GitHub) and v2.29.0 (GitLab)*
</li>
<li>
**Default Value**: Disabled
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

#### `PIPELINES_FEATURE_EXPERIMENT_USE_MISE_EXEC_TG_WRAPPER`
<ul>
<li>
Enables Pipelines to wrap OpenTofu/Terraform execution with `mise exec`. When enabled, individual units can override the default OpenTofu/Terraform version specified in the repository root by including a `mise.toml` or `.mise.toml` configuration file in their directory.

Example `mise.toml` configuration:
```toml
[tools]
opentofu = "1.6.2"
```
</li>
<li>
**Default Value**: Disabled
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

#### `PIPELINES_FEATURE_VALIDATE_DAG_ON_DELETE`
<ul>
<li>
Validates the [Terragrunt DAG](https://docs.terragrunt.com/getting-started/terminology#directed-acyclic-graph-dag) when files are deleted in a pull/merge request. Pipelines inspects the DAG that would result from merging the change and cross-references the deleted files against every active unit's `dependencies` and `reading` (files marked with [`mark_as_read`](https://docs.terragrunt.com/reference/hcl/functions/#mark_as_read)) entries. If a remaining unit still depends on a deleted file or unit directory, Pipelines prevents the plan from running, surfacing the broken reference instead of letting it appear as a confusing error during `terragrunt plan/apply`.

This check only blocks the run on pull/merge requests. On other events violations are logged as warnings.

Requires Terragrunt newer than `v0.91.3` to validate `mark_as_read` entries. On older versions only `dependencies` are checked.
</li>
<li>
**Default Value**: Disabled
</li>
<li>
**How to Enable**: Set to `"true"`
</li>
</ul>

## Deprecated Flags

The following flags are valid in Pipelines GitHub v3/GitLab v1 but are deprecated in Pipelines GitHub v4+/GitLab v2+.

#### `PIPELINES_FEATURE_TERRAGRUNT_INCLUDE_UNITS_READING`
<ul>
<li>
Enables FileChanged jobs where changes to non HCL files trigger Terragrunt runs using [queue-include-units-reading](https://terragrunt.gruntwork.io/docs/reference/cli-options/#queue-include-units-reading).

This is a break-glass feature flag and can be used to disable this functionality if it is causing issues.
</li>
<li>
**Default Value**: Enabled if the detected Terragrunt version supports [queue-include-units-reading](https://terragrunt.gruntwork.io/docs/reference/cli-options/#queue-include-units-reading)
</li>
<li>
**How to Disable**: Set to `"false"`
</li>
</ul>

#### `PIPELINES_FEATURE_TERRAGRUNT_STACK_GENERATE`
<ul>
<li>
Enables native Terragrunt stack support using commands like `terragrunt stack generate`.

This is a break-glass feature flag and can be used to disable this functionality if it is causing issues.
</li>
<li>
**Default Value**: Enabled if the detected Terragrunt version supports [stacks](https://terragrunt.gruntwork.io/docs/reference/cli-options/#stack-commands)
</li>
<li>
**How to Disable**: Set to `"false"`
</li>
</ul>
