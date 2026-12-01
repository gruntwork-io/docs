
# Gruntwork release 2026-11

<p style={{marginTop: "-25px"}}><small><a href="/guides">Guides</a> / <a href="/guides/stay-up-to-date">Update Guides</a> / <a href="/guides/stay-up-to-date/releases">Releases</a> / 2026-11</small></p>

This page lists all the updates to the [Gruntwork Infrastructure as Code Library](https://gruntwork.io/infrastructure-as-code-library/) that were released in 2026-11.
For instructions on how to use these updates in your code, check out the [updating documentation](/library/stay-up-to-date/updating).

Here are the repos that were updated:

- [boilerplate](#boilerplate)
- [pipelines-actions](#pipelines-actions)
- [pipelines-cli](#pipelines-cli)
- [pipelines-credentials](#pipelines-credentials)
- [pipelines-workflows](#pipelines-workflows)
- [repo-copier](#repo-copier)
- [terraform-aws-architecture-catalog](#terraform-aws-architecture-catalog)
- [terraform-aws-cache](#terraform-aws-cache)
- [terraform-aws-ci](#terraform-aws-ci)
- [terraform-aws-cis-service-catalog](#terraform-aws-cis-service-catalog)
- [terraform-aws-control-tower](#terraform-aws-control-tower)
- [terraform-aws-data-storage](#terraform-aws-data-storage)
- [terraform-aws-eks](#terraform-aws-eks)
- [terraform-aws-lambda](#terraform-aws-lambda)
- [terraform-aws-messaging](#terraform-aws-messaging)
- [terraform-aws-monitoring](#terraform-aws-monitoring)
- [terraform-aws-openvpn](#terraform-aws-openvpn)
- [terraform-aws-service-catalog](#terraform-aws-service-catalog)
- [terraform-aws-static-assets](#terraform-aws-static-assets)


## boilerplate


### [v0.17.1](https://github.com/gruntwork-io/boilerplate/releases/tag/v0.17.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/23/2026 | <a href="https://github.com/gruntwork-io/boilerplate/releases/tag/v0.17.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * chore: Bumping go to `v1.27.3` by @yhakbar in https://github.com/gruntwork-io/boilerplate/pull/334
* build(deps): bump go.opentelemetry.io/otel/sdk from 1.43.0 to 1.45.0 by @dependabot[bot] in https://github.com/gruntwork-io/boilerplate/pull/324
* build(deps): bump the go-dependencies group across 1 directory with 4 updates by @dependabot[bot] in https://github.com/gruntwork-io/boilerplate/pull/335
* build(deps): bump github.com/go-jose/go-jose/v4 from 4.1.4 to 4.1.6 by @dependabot[bot] in https://github.com/gruntwork-io/boilerplate/pull/336
* build(deps): bump the go-dependencies group with 2 updates by @dependabot[bot] in https://github.com/gruntwork-io/boilerplate/pull/337
* build(deps): bump go.opentelemetry.io/otel/sdk from 1.45.0 to 1.47.0 by @dependabot[bot] in https://github.com/gruntwork-io/boilerplate/pull/339
* fix: give dependency vars their declared type in warm render by @ZachGoldberg in https://github.com/gruntwork-io/boilerplate/pull/344

* @ZachGoldberg made their first contribution in https://github.com/gruntwork-io/boilerplate/pull/344

**Full Changelog**: https://github.com/gruntwork-io/boilerplate/compare/v0.17.0...v0.17.1

</div>



## pipelines-actions


### [v4.16.4](https://github.com/gruntwork-io/pipelines-actions/releases/tag/v4.16.4)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/24/2026 | <a href="https://github.com/gruntwork-io/pipelines-actions/releases/tag/v4.16.4">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * Don&apos;t persist checkout credentials by @Resonance1584 in https://github.com/gruntwork-io/pipelines-actions/pull/181


**Full Changelog**: https://github.com/gruntwork-io/pipelines-actions/compare/v4.16.3...v4.16.4

</div>


### [v4.16.3](https://github.com/gruntwork-io/pipelines-actions/releases/tag/v4.16.3)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/6/2026 | <a href="https://github.com/gruntwork-io/pipelines-actions/releases/tag/v4.16.3">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * chore: Bumping `mise` to `2026.11.3` and the action to `v5.2.7` by @Resonance1584 in https://github.com/gruntwork-io/pipelines-actions/pull/179


**Full Changelog**: https://github.com/gruntwork-io/pipelines-actions/compare/v4.16.2...v4.16.3

</div>


### [v4.16.2](https://github.com/gruntwork-io/pipelines-actions/releases/tag/v4.16.2)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/2/2026 | <a href="https://github.com/gruntwork-io/pipelines-actions/releases/tag/v4.16.2">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * Update mise to 2026.10.25. mise-action to v5.2.5 by @Resonance1584 in https://github.com/gruntwork-io/pipelines-actions/pull/178


**Full Changelog**: https://github.com/gruntwork-io/pipelines-actions/compare/v4.16.1...v4.16.2

</div>



## pipelines-cli


### [v0.72.0](https://github.com/gruntwork-io/pipelines-cli/releases/tag/v0.72.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/17/2026 | <a href="https://github.com/gruntwork-io/pipelines-cli/releases/tag/v0.72.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  Details on user-facing changes will be documented in the release notes for:
- https://github.com/gruntwork-io/pipelines-workflows
- https://gitlab.com/gruntwork-io/pipelines-workflows

</div>


### [v0.71.0](https://github.com/gruntwork-io/pipelines-cli/releases/tag/v0.71.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/5/2026 | <a href="https://github.com/gruntwork-io/pipelines-cli/releases/tag/v0.71.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  Details on user-facing changes will be documented in the release notes for:
- https://github.com/gruntwork-io/pipelines-workflows
- https://gitlab.com/gruntwork-io/pipelines-workflows

</div>



## pipelines-credentials


### [v2.1.0](https://github.com/gruntwork-io/pipelines-credentials/releases/tag/v2.1.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/17/2026 | <a href="https://github.com/gruntwork-io/pipelines-credentials/releases/tag/v2.1.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * Retry token responses that aren&apos;t JSON by @oredavids in https://github.com/gruntwork-io/pipelines-credentials/pull/29


**Full Changelog**: https://github.com/gruntwork-io/pipelines-credentials/compare/v2.0.0...v2.1.0

</div>



## pipelines-workflows


### [v4.34.2](https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.34.2)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/24/2026 | <a href="https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.34.2">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

Fixes some issues where the github actions token was used instead of the pipelines org read token during Terragrunt CAS rewrites.


**Full Changelog**: https://github.com/gruntwork-io/pipelines-workflows/compare/v4.34.1...v4.34.2

</div>


### [v4.34.1](https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.34.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/17/2026 | <a href="https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.34.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

Pipelines now uses [pipelines-credentials v2.1.0](https://github.com/gruntwork-io/pipelines-credentials/releases/tag/v2.1.0). A token request that gets a response without a token, such as an HTML page, is now retried instead of failing the job on the first attempt. Each request times out after 30 seconds, and a failed attempt logs the response&apos;s status, headers and body.

**Full Changelog**: https://github.com/gruntwork-io/pipelines-workflows/compare/v4.34.0...v4.34.1


</div>


### [v4.34.0](https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.34.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/17/2026 | <a href="https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.34.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

Unlock All now clears stuck state locks for GCP units. For each unit with a `gcs` backend, Pipelines deletes that unit&apos;s lock object; nothing else in the bucket is touched and no re-init is needed. Requires Terragrunt 1.0+. See [Unlocking state](https://docs.gruntwork.io/2.0/docs/pipelines/guides/unlock).


With `PIPELINES_FEATURE_EXPERIMENT_UNLOCK_ALL_LOCK_TABLE_FROM_REMOTE_STATE` enabled, Unlock All reads each unit&apos;s `remote_state` and deletes only the DynamoDB lock tables your units use, in their own regions, instead of `terraform-locks` in every region. Custom table names are supported; units using S3 native locking are skipped. Requires Terragrunt 1.0+. With the flag off, behaviour is unchanged. See [Feature flags](https://docs.gruntwork.io/2.0/reference/pipelines/feature-flags).


AWS units are re-initialized even if part of Unlock All fails

**Full Changelog**: https://github.com/gruntwork-io/pipelines-workflows/compare/v4.33.0...v4.34.0


</div>


### [v4.33.0](https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.33.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/6/2026 | <a href="https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.33.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

   ## What&apos;s Changed


Also sets `export_path: false` in mise-action which may fix issues causing nested mise.toml files from overriding correctly.


Units excluded from a run are now reported with no drift instead of failing drift detection.


Using a function call in an `env` block now returns an error instead of being silently ignored.


On GitHub Enterprise, Pipelines now uses `GITHUB_API_URL` when it is set, instead of assuming the API is at `&lt;server URL&gt;/api/v3/`.

**Full Changelog**: https://github.com/gruntwork-io/pipelines-workflows/compare/v4.32.1...v4.33.0

</div>



## repo-copier


### [v0.9.0](https://github.com/gruntwork-io/repo-copier/releases/tag/v0.9.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/16/2026 | <a href="https://github.com/gruntwork-io/repo-copier/releases/tag/v0.9.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  
We&apos;ve added two new reposets for our platform enterprise customers: pipelines and agentic-iac-library. Pipelines represents the workflows, actions and binary release repos and the new Agentic IaC Library is a new substrate we created to provide context to AI agents when generating Terragrunt stacks.

* feat: add pipelines reposets by @odgrim in https://github.com/gruntwork-io/repo-copier/pull/312
* add agentic library (aws only) by @odgrim in https://github.com/gruntwork-io/repo-copier/pull/313


**Full Changelog**: https://github.com/gruntwork-io/repo-copier/compare/v0.8.0...v0.9.0

</div>



## terraform-aws-architecture-catalog


### [v6.3.1](https://github.com/gruntwork-io/terraform-aws-architecture-catalog/releases/tag/v6.3.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/12/2026 | <a href="https://github.com/gruntwork-io/terraform-aws-architecture-catalog/releases/tag/v6.3.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * Remove go-commons dependency by @kkrav3ts in https://github.com/gruntwork-io/terraform-aws-architecture-catalog/pull/1242

**Full Changelog**: https://github.com/gruntwork-io/terraform-aws-architecture-catalog/compare/v6.3.0...v6.3.1

</div>


### [v6.3.0](https://github.com/gruntwork-io/terraform-aws-architecture-catalog/releases/tag/v6.3.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/5/2026 | <a href="https://github.com/gruntwork-io/terraform-aws-architecture-catalog/releases/tag/v6.3.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * Fix management pipelines roles, S3 TLS SCP and live-root template by @Resonance1584 in https://github.com/gruntwork-io/terraform-aws-architecture-catalog/pull/1235
* Bump default OpenTofu to 1.13.2 and Terragrunt to 1.2.1 by @Resonance1584 in https://github.com/gruntwork-io/terraform-aws-architecture-catalog/pull/1237
* Allow tag updates on Account Factory provisioned products by @Resonance1584 in https://github.com/gruntwork-io/terraform-aws-architecture-catalog/pull/1239
* Bump CIS VPC module default to v1.3.2 by @Resonance1584 in https://github.com/gruntwork-io/terraform-aws-architecture-catalog/pull/1241


**Full Changelog**: https://github.com/gruntwork-io/terraform-aws-architecture-catalog/compare/v6.2.3...v6.3.0

</div>



## terraform-aws-cache


### [v2.1.0](https://github.com/gruntwork-io/terraform-aws-cache/releases/tag/v2.1.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/25/2026 | Modules affected: redis_copy_snapshot | <a href="https://github.com/gruntwork-io/terraform-aws-cache/releases/tag/v2.1.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Update terraform-aws-lambda to v1.5.0 and bump python runtime to 3.13




</div>



## terraform-aws-ci


### [v1.5.0](https://github.com/gruntwork-io/terraform-aws-ci/releases/tag/v1.5.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/25/2026 | Modules affected: ec2-backup, ecs-deploy-runner | <a href="https://github.com/gruntwork-io/terraform-aws-ci/releases/tag/v1.5.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Update terraform-aws-lambda to v1.5.0 





</div>


### [v1.4.0](https://github.com/gruntwork-io/terraform-aws-ci/releases/tag/v1.4.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/11/2026 | Modules affected: ecs-deploy-runner, infrastructure-deployer | <a href="https://github.com/gruntwork-io/terraform-aws-ci/releases/tag/v1.4.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- feat: add gw: namespaced tagging and scheduled cloud-nuke cleanup
- chore: bump cloud-nuke to v0.49.0
- chore: run cloud-nuke cleanup across all regions
- fix: harden cloud-nuke cleanup CI and bump to v0.50.0
- Scope cloud-nuke cleanup to repo resource types (v0.51.0)
- Bump cloud-nuke cleanup to v0.52.0 (parallel scan)
- chore: migrate terraform-aws-ci terratests to Terratest v2 beta
- Remove go-commons dependency and fix failing CI tests



</div>



## terraform-aws-cis-service-catalog


### [v1.3.3](https://github.com/gruntwork-io/terraform-aws-cis-service-catalog/releases/tag/v1.3.3)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/11/2026 | <a href="https://github.com/gruntwork-io/terraform-aws-cis-service-catalog/releases/tag/v1.3.3">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Remove go-commons from tests and lower security test parallelism



</div>


### [v1.3.2](https://github.com/gruntwork-io/terraform-aws-cis-service-catalog/releases/tag/v1.3.2)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/5/2026 | Modules affected: security, networking | <a href="https://github.com/gruntwork-io/terraform-aws-cis-service-catalog/releases/tag/v1.3.2">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- chore: migrate cis-service-catalog terratests to Terratest v2 beta
- fix: Use partition aware ARNs
- fix: Update Macie log group to use partition in ARN
- fix: Pass allow_private_persistence_internet_access to the VPC NACLs





</div>



## terraform-aws-control-tower


### [v2.2.0](https://github.com/gruntwork-io/terraform-aws-control-tower/releases/tag/v2.2.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/5/2026 | Modules affected: landingzone | <a href="https://github.com/gruntwork-io/terraform-aws-control-tower/releases/tag/v2.2.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Allow tag updates on Account Factory provisioned products





</div>



## terraform-aws-data-storage


### [v1.5.0](https://github.com/gruntwork-io/terraform-aws-data-storage/releases/tag/v1.5.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/17/2026 | Modules affected: - rds, - rds-replicas, - aurora | <a href="https://github.com/gruntwork-io/terraform-aws-data-storage/releases/tag/v1.5.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  
- `rds`
- `rds-replicas`
- `aurora`


- **Add `warning_event_categories` to `rds`, `rds-replicas` and `aurora`** (#613). When set, an apply shows RDS events in the named categories, such as a failed parameter change, as Terraform warnings. The input is optional, and leaving it unset plans no change to these modules&apos; resources. **Breaking:** raises these modules&apos; AWS provider floor from `&gt;= 5.0.0` to `&gt;= 6.64.0`.


`rds`, `rds-replicas` and `aurora` now require AWS provider 6.64.0 or later.

- If you are on AWS provider 6.x, raise your provider constraint to allow 6.64.0 or later, and run `terraform init -upgrade`.
- If you are on AWS provider 5.x, this release **needs a major provider upgrade first**, with breaking changes across every resource in your configuration, not only these modules. Follow HashiCorp&apos;s [AWS provider version 6 upgrade guide](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/guides/version-6-upgrade), then take this release.

If you cannot upgrade the provider yet, stay on v1.4.2, which has every other fix up to this release.


- https://github.com/gruntwork-io/terraform-aws-data-storage/pull/613

**Full Changelog**: https://github.com/gruntwork-io/terraform-aws-data-storage/compare/v1.4.2...v1.5.0


</div>


### [v1.4.2](https://github.com/gruntwork-io/terraform-aws-data-storage/releases/tag/v1.4.2)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/17/2026 | Modules affected: - dms | <a href="https://github.com/gruntwork-io/terraform-aws-data-storage/releases/tag/v1.4.2">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  
- `dms`


- **Fix `dms` replacing an S3 endpoint on every apply** (#611). With `source_endpoint_kms_key_arn` or `target_endpoint_kms_key_arn` set, AWS provider versions before 6.51 planned a replacement of the S3 endpoint on every apply, because the module passed a KMS key that AWS neither uses nor returns for S3 endpoints. On 6.51 and later, this also removes the provider&apos;s deprecation warning. The database endpoint still receives the key. Backward compatible; no action required to upgrade.
- **Move the MySQL examples and tests from 8.0 to 8.4** (#612). MySQL 8.0 is now in paid RDS Extended Support. Also fixes `rds-with-replicas` so its read replica uses the example&apos;s parameter group. Examples and tests only; no module changes.


- https://github.com/gruntwork-io/terraform-aws-data-storage/pull/611
- https://github.com/gruntwork-io/terraform-aws-data-storage/pull/612

**Full Changelog**: https://github.com/gruntwork-io/terraform-aws-data-storage/compare/v1.4.1...v1.4.2


</div>


### [v1.4.1](https://github.com/gruntwork-io/terraform-aws-data-storage/releases/tag/v1.4.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/16/2026 | Modules affected: - dms | <a href="https://github.com/gruntwork-io/terraform-aws-data-storage/releases/tag/v1.4.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  
- `dms`


- **Fix `dms` plan failure on Terraform 1.4 through 1.11** (#610). With `task_compute_config` unset, plan failed with `Attempt to get attribute from null value`, because a precondition relied on `||` short-circuiting, which Terraform only supports from 1.12. Backward compatible; no action required to upgrade.


- https://github.com/gruntwork-io/terraform-aws-data-storage/pull/610

**Full Changelog**: https://github.com/gruntwork-io/terraform-aws-data-storage/compare/v1.4.0...v1.4.1


</div>



## terraform-aws-eks


### [v5.3.0](https://github.com/gruntwork-io/terraform-aws-eks/releases/tag/v5.3.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/11/2026 | Modules affected: eks-aws-auth-merger, eks-cluster-control-plane, eks-ebs-csi-driver, eks-k8s-cluster-autoscaler | <a href="https://github.com/gruntwork-io/terraform-aws-eks/releases/tag/v5.3.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Add Support for EKS 1.36
- Remove go-commons dependency



</div>


### [v5.2.0](https://github.com/gruntwork-io/terraform-aws-eks/releases/tag/v5.2.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/4/2026 | Modules affected: eks-cluster-workers | <a href="https://github.com/gruntwork-io/terraform-aws-eks/releases/tag/v5.2.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Migrate EKS terratests to Terratest v2 beta
- Add launch template tag specifications to eks-cluster-workers


</div>



## terraform-aws-lambda


### [v1.5.1](https://github.com/gruntwork-io/terraform-aws-lambda/releases/tag/v1.5.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/11/2026 | Modules affected: run-lambda-entrypoint | <a href="https://github.com/gruntwork-io/terraform-aws-lambda/releases/tag/v1.5.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Remove go-commons dependency



</div>



## terraform-aws-messaging


### [v1.1.1](https://github.com/gruntwork-io/terraform-aws-messaging/releases/tag/v1.1.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/25/2026 | Modules affected: _None, | <a href="https://github.com/gruntwork-io/terraform-aws-messaging/releases/tag/v1.1.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Update terraform-aws-lambda to v1.5.0 in examples





</div>



## terraform-aws-monitoring


### [v1.5.0](https://github.com/gruntwork-io/terraform-aws-monitoring/releases/tag/v1.5.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/25/2026 | Modules affected: logs | <a href="https://github.com/gruntwork-io/terraform-aws-monitoring/releases/tag/v1.5.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Update terraform-aws-lambda to v1.5.0




</div>



## terraform-aws-openvpn


### [v1.1.0](https://github.com/gruntwork-io/terraform-aws-openvpn/releases/tag/v1.1.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/24/2026 | <a href="https://github.com/gruntwork-io/terraform-aws-openvpn/releases/tag/v1.1.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * fix: harden cloud-nuke cleanup CI and bump to v0.50.0 by @james00012 in https://github.com/gruntwork-io/terraform-aws-openvpn/pull/289
* Scope cloud-nuke cleanup to repo resource types (v0.51.0) by @james00012 in https://github.com/gruntwork-io/terraform-aws-openvpn/pull/290
* Bump cloud-nuke cleanup to v0.52.0 (parallel scan) by @james00012 in https://github.com/gruntwork-io/terraform-aws-openvpn/pull/291
* chore: migrate openvpn terratests to Terratest v2 beta by @james00012 in https://github.com/gruntwork-io/terraform-aws-openvpn/pull/292
* Remove go-commons dependency by @kkrav3ts in https://github.com/gruntwork-io/terraform-aws-openvpn/pull/293


**Full Changelog**: https://github.com/gruntwork-io/terraform-aws-openvpn/compare/v1.0.0...v1.1.0

</div>



## terraform-aws-service-catalog


### [v2.22.1](https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.22.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/11/2026 | <a href="https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.22.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Remove go-commons from tests and fix for-production smoke test



</div>


### [v2.23.0](https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.23.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/12/2026 | Modules affected: services | <a href="https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.23.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- fix(eks-cluster): expose aws_partition and pass it to the control plane



</div>


### [v2.22.0](https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.22.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/2/2026 | Modules affected: mgmt, services | <a href="https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.22.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- docs(tailscale-subnet-router-v2): warn against accept-routes=true
- fix(eks-workers,eks-cluster): standard AL2023 base AMI and core component add-on docs



</div>



## terraform-aws-static-assets


### [v1.3.1](https://github.com/gruntwork-io/terraform-aws-static-assets/releases/tag/v1.3.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 11/25/2026 | Modules affected: _None, | <a href="https://github.com/gruntwork-io/terraform-aws-static-assets/releases/tag/v1.3.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Update terraform-aws-lambda to v1.5.0 in examples





</div>

<!-- ##DOCS-SOURCER-START
{
  "sourcePlugin": "releases",
  "hash": "06b40ab6392846eb1a2807319b786281"
}
##DOCS-SOURCER-END -->
