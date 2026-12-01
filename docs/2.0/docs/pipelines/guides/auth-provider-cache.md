# Reusing Credentials Across Units

Terragrunt runs the Pipelines authentication command several times for every unit in a run. With Terragrunt's [`auth-provider-cache`](https://docs.terragrunt.com/reference/experiments/active#auth-provider-cache) experiment enabled, Pipelines tells Terragrunt which units share credentials. Terragrunt then fetches the credentials once and reuses them for all of those units. Runs spend less time authenticating, and runs that change many units in one environment save the most.

:::caution
`auth-provider-cache` is an experimental Terragrunt feature, and its behavior may change in later Terragrunt releases.

Leave feedback in the [`auth-provider-cache` GitHub Discussion](https://github.com/gruntwork-io/terragrunt/discussions/7440).
:::

## Requirements

- Terragrunt v1.2.3 or later, pinned in your repository's `.mise.toml`. See [Terragrunt Version Compatibility](/2.0/reference/pipelines/terragrunt-version-compatibility).
- GitHub: `pipelines-workflows` TODO or later.
- GitLab: `pipelines-workflows` TODO or later.
- An environment that authenticates with an [`aws_oidc`](/2.0/reference/pipelines/configurations-as-code/api#aws_oidc-block), [`azure_oidc`](/2.0/reference/pipelines/configurations-as-code/api#azure_oidc-block), or [`gcp_oidc`](/2.0/reference/pipelines/configurations-as-code/api#gcp_oidc-block) block. Pipelines does not tell Terragrunt to reuse the output of [`custom`](/2.0/docs/pipelines/concepts/cloud-auth/custom) authentication.

With earlier workflow versions, the experiment has no effect, and Terragrunt runs the authentication command for every unit. See [Updating Pipelines](/2.0/docs/pipelines/guides/updating-pipelines) to upgrade.

## Enable the experiment

Turn the experiment on with an environment variable in your repository configuration:

```hcl title=".gruntwork/repository.hcl"
repository {
  env {
    TG_EXPERIMENT = "auth-provider-cache"
  }
}
```

Pipelines sets the variables in the [`env` block](/2.0/reference/pipelines/configurations-as-code/api#env-block) on every Terragrunt command it runs. `TG_EXPERIMENT` is a comma-separated list, so if it already names other experiments, add `auth-provider-cache` to the list.

To turn the experiment off, remove `auth-provider-cache` from `TG_EXPERIMENT`.

## Which units share credentials

Terragrunt reuses one set of credentials for every unit that matches the [`filter`](/2.0/reference/pipelines/configurations-as-code/api#filter-block-attributes) paths of the environment the credentials came from.

Terragrunt reuses credentials only within a single unit when:

- The unit has a [`gruntwork.hcl`](/2.0/reference/pipelines/configurations-as-code#local-configurations) file whose `unit` block sets its own `authentication`.
- Another unit that matches the environment's paths sets its own `authentication` in a `gruntwork.hcl` file. Every unit in that environment then gets its own credentials.
- The environment's `filter` block lists more than 256 paths.
