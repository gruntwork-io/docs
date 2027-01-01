
# Gruntwork release 2026-12

<p style={{marginTop: "-25px"}}><small><a href="/guides">Guides</a> / <a href="/guides/stay-up-to-date">Update Guides</a> / <a href="/guides/stay-up-to-date/releases">Releases</a> / 2026-12</small></p>

This page lists all the updates to the [Gruntwork Infrastructure as Code Library](https://gruntwork.io/infrastructure-as-code-library/) that were released in 2026-12.
For instructions on how to use these updates in your code, check out the [updating documentation](/library/stay-up-to-date/updating).

Here are the repos that were updated:

- [boilerplate](#boilerplate)
- [pipelines-actions](#pipelines-actions)
- [pipelines-cli](#pipelines-cli)
- [pipelines-credentials](#pipelines-credentials)
- [pipelines-workflows](#pipelines-workflows)
- [repo-copier](#repo-copier)
- [terraform-aws-cis-service-catalog](#terraform-aws-cis-service-catalog)
- [terraform-aws-control-tower](#terraform-aws-control-tower)
- [terraform-aws-ecs](#terraform-aws-ecs)
- [terraform-aws-monitoring](#terraform-aws-monitoring)
- [terraform-aws-openvpn](#terraform-aws-openvpn)
- [terraform-aws-security](#terraform-aws-security)
- [terraform-aws-service-catalog](#terraform-aws-service-catalog)
- [terraform-aws-static-assets](#terraform-aws-static-assets)
- [terraform-aws-vpc](#terraform-aws-vpc)


## boilerplate


### [v0.18.0](https://github.com/gruntwork-io/boilerplate/releases/tag/v0.18.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/31/2026 | <a href="https://github.com/gruntwork-io/boilerplate/releases/tag/v0.18.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  - **New:** `--output-root FOLDER` makes the CLI refuse to write outside that folder. It&apos;s off by default.
- **Changed:** a template file or folder name that renders outside the output folder is now an error.
- **Changed, WASM only:** numbers and untyped variables render as they do in the CLI. `eq .N 5.0` and `printf &quot;%.2f&quot; .N` now fail on a plain `5`: declare it `type: float`, or send `5.0`. An untyped `false` now counts as true: declare it `type: bool`. The [migration guide](https://github.com/gruntwork-io/boilerplate/pull/352) is in #352.

* fix: pin Bun 1.4.3 for the docs build on Vercel by @ZachGoldberg in https://github.com/gruntwork-io/boilerplate/pull/349
* build(deps): bump jdx/mise-action from 4 to 5 by @dependabot[bot] in https://github.com/gruntwork-io/boilerplate/pull/338
* fix(templates): reject template paths that render outside the output folder by @denis256 in https://github.com/gruntwork-io/boilerplate/pull/351
* fix: render numbers in the WASM builds as the CLI does by @odgrim in https://github.com/gruntwork-io/boilerplate/pull/352
* feat: add --output-root to refuse writes outside a folder by @odgrim in https://github.com/gruntwork-io/boilerplate/pull/353


**Full Changelog**: https://github.com/gruntwork-io/boilerplate/compare/v0.17.1...v0.18.0


</div>



## pipelines-actions


### [v4.18.0](https://github.com/gruntwork-io/pipelines-actions/releases/tag/v4.18.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/14/2026 | <a href="https://github.com/gruntwork-io/pipelines-actions/releases/tag/v4.18.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * Tell preflight which scopes the Gruntwork Developer Portal API withheld by @ZachGoldberg in https://github.com/gruntwork-io/pipelines-actions/pull/183


**Full Changelog**: https://github.com/gruntwork-io/pipelines-actions/compare/v4.17.0...v4.18.0

</div>


### [v4.17.0](https://github.com/gruntwork-io/pipelines-actions/releases/tag/v4.17.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/11/2026 | <a href="https://github.com/gruntwork-io/pipelines-actions/releases/tag/v4.17.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * Don&apos;t minimize the pinned status comment by @Resonance1584 in https://github.com/gruntwork-io/pipelines-actions/pull/182
* Verify the Pipelines CLI signature before installing by @Resonance1584 in https://github.com/gruntwork-io/pipelines-actions/pull/184


**Full Changelog**: https://github.com/gruntwork-io/pipelines-actions/compare/v4.16.4...v4.17.0

</div>



## pipelines-cli


### [v0.75.0](https://github.com/gruntwork-io/pipelines-cli/releases/tag/v0.75.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/14/2026 | <a href="https://github.com/gruntwork-io/pipelines-cli/releases/tag/v0.75.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  Details on user-facing changes will be documented in the release notes for:
- https://github.com/gruntwork-io/pipelines-workflows
- https://gitlab.com/gruntwork-io/pipelines-workflows

</div>


### [v0.74.1](https://github.com/gruntwork-io/pipelines-cli/releases/tag/v0.74.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/11/2026 | <a href="https://github.com/gruntwork-io/pipelines-cli/releases/tag/v0.74.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  Details on user-facing changes will be documented in the release notes for:
- https://github.com/gruntwork-io/pipelines-workflows
- https://gitlab.com/gruntwork-io/pipelines-workflows

</div>


### [v0.73.0](https://github.com/gruntwork-io/pipelines-cli/releases/tag/v0.73.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/4/2026 | <a href="https://github.com/gruntwork-io/pipelines-cli/releases/tag/v0.73.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  Details on user-facing changes will be documented in the release notes for:
- https://github.com/gruntwork-io/pipelines-workflows
- https://gitlab.com/gruntwork-io/pipelines-workflows

</div>



## pipelines-credentials


### [v2.2.0](https://github.com/gruntwork-io/pipelines-credentials/releases/tag/v2.2.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/14/2026 | <a href="https://github.com/gruntwork-io/pipelines-credentials/releases/tag/v2.2.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * Withhold tokens the Gruntwork Developer Portal API won&apos;t issue to this run by @ZachGoldberg in https://github.com/gruntwork-io/pipelines-credentials/pull/30

* @ZachGoldberg made their first contribution in https://github.com/gruntwork-io/pipelines-credentials/pull/30

**Full Changelog**: https://github.com/gruntwork-io/pipelines-credentials/compare/v2.1.1...v2.2.0

</div>


### [v2.1.1](https://github.com/gruntwork-io/pipelines-credentials/releases/tag/v2.1.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/11/2026 | <a href="https://github.com/gruntwork-io/pipelines-credentials/releases/tag/v2.1.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  (no release notes found)

</div>



## pipelines-workflows


### [v4.37.0](https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.37.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/14/2026 | <a href="https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.37.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

New organization setting in the Gruntwork Developer Portal, under GitHub App - Pipelines tokens. With it on, runs outside the deploy branch can no longer get tokens that can push or merge. This is a least-privilege security improvement only with no intended user-visible behavior change. Pull request plans, comments and status updates work as before in out of the box Pipelines workflows.


- Pipelines CLI v0.75.0
- pipelines-actions v4.18.0
- pipelines-credentials v2.2.0

**Full Changelog**: https://github.com/gruntwork-io/pipelines-workflows/compare/v4.36.0...v4.37.0


</div>


### [v4.36.0](https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.36.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/11/2026 | <a href="https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.36.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

With `new_comment_per_push = false`, the single status comment is no longer minimized on each push. Pinned comments already minimized on open PRs stay hidden until you unhide them.


New `skip_new_account_plan` option in the `account_factory` block. Allows disabling the plan step during new account baselining.

**Full Changelog**: https://github.com/gruntwork-io/pipelines-workflows/compare/v4.35.0...v4.36.0

</div>


### [v4.35.0](https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.35.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/4/2026 | <a href="https://github.com/gruntwork-io/pipelines-workflows/releases/tag/v4.35.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

With `PIPELINES_FEATURE_EXPERIMENT_MULTIPLE_AUTHENTICATION_PROVIDERS` enabled, an `authentication` block can hold `aws_oidc`, `azure_oidc`, `gcp_oidc` and any number of `custom` blocks. Pipelines builds credentials for each block and merges them. A value set by more than one block is an error. With the flag off, only the first block is used, as before. See [Feature flags](https://docs.gruntwork.io/2.0/reference/pipelines/feature-flags).


With `consolidate_deleted = true`, units from a deleted stack now run in one `run --all` job, in dependency order, instead of one job per unit.


With `PIPELINES_FEATURE_EXPERIMENT_MINIMIZE_BLAST_RADIUS` enabled, consolidated jobs now also pass `--queue-strict-include`, so dependencies outside the change are no longer planned or applied.


A unit excluded from a run that has no matching environment no longer fails the status update.

**Full Changelog**: https://github.com/gruntwork-io/pipelines-workflows/compare/v4.34.2...v4.35.0

</div>



## repo-copier


### [v0.10.0](https://github.com/gruntwork-io/repo-copier/releases/tag/v0.10.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/2/2026 | <a href="https://github.com/gruntwork-io/repo-copier/releases/tag/v0.10.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  Add a --no-issues flag to skip copying the issue manifest

**Full Changelog**: https://github.com/gruntwork-io/repo-copier/compare/v0.9.0...v0.10.0

</div>



## terraform-aws-cis-service-catalog


### [v1.3.6](https://github.com/gruntwork-io/terraform-aws-cis-service-catalog/releases/tag/v1.3.6)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/15/2026 | Modules affected: networking | <a href="https://github.com/gruntwork-io/terraform-aws-cis-service-catalog/releases/tag/v1.3.6">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- feat(networking/vpc): bump service-catalog to v2.26.0, expose flow_log_create_public_access_block




</div>


### [v1.3.5](https://github.com/gruntwork-io/terraform-aws-cis-service-catalog/releases/tag/v1.3.5)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/15/2026 | Modules affected: landingzone | <a href="https://github.com/gruntwork-io/terraform-aws-cis-service-catalog/releases/tag/v1.3.5">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- feat(landingzone): bump service-catalog to v2.25.0, expose create_public_access_block




</div>


### [v1.3.4](https://github.com/gruntwork-io/terraform-aws-cis-service-catalog/releases/tag/v1.3.4)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/12/2026 | Modules affected: landingzone, observability, security | <a href="https://github.com/gruntwork-io/terraform-aws-cis-service-catalog/releases/tag/v1.3.4">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- feat: bump terraform-aws-security to v1.11.0, expose create_public_access_block




</div>



## terraform-aws-control-tower


### [v2.2.1](https://github.com/gruntwork-io/terraform-aws-control-tower/releases/tag/v2.2.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/15/2026 | Modules affected: landingzone | <a href="https://github.com/gruntwork-io/terraform-aws-control-tower/releases/tag/v2.2.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- feat(landingzone): bump service-catalog to v2.25.0 and macie to v1.3.4, expose create_public_access_block



</div>



## terraform-aws-ecs


### [v1.4.3](https://github.com/gruntwork-io/terraform-aws-ecs/releases/tag/v1.4.3)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/11/2026 | Modules affected: No | <a href="https://github.com/gruntwork-io/terraform-aws-ecs/releases/tag/v1.4.3">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Test and CI improvements
- All examples upgraded to use AL2023 AMIs





</div>



## terraform-aws-monitoring


### [v1.5.1](https://github.com/gruntwork-io/terraform-aws-monitoring/releases/tag/v1.5.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/12/2026 | Modules affected: logs | <a href="https://github.com/gruntwork-io/terraform-aws-monitoring/releases/tag/v1.5.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- feat(load-balancer-access-logs): bump private-s3-bucket to v1.11.0, expose create_public_access_block




</div>



## terraform-aws-openvpn


### [v1.1.1](https://github.com/gruntwork-io/terraform-aws-openvpn/releases/tag/v1.1.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/12/2026 | Modules affected: openvpn-server | <a href="https://github.com/gruntwork-io/terraform-aws-openvpn/releases/tag/v1.1.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- feat(openvpn-server): bump private-s3-bucket to v1.11.0, expose create_public_access_block




</div>



## terraform-aws-security


### [v1.11.0](https://github.com/gruntwork-io/terraform-aws-security/releases/tag/v1.11.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/11/2026 | Modules affected: - aws-config-bucket, - aws-config-multi-region, - aws-config, - cloudtrail-bucket | <a href="https://github.com/gruntwork-io/terraform-aws-security/releases/tag/v1.11.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Expose `create_public_access_block` on the CloudTrail, AWS Config and GuardDuty bucket modules and pass it through to `private-s3-bucket`.







</div>


### [v1.10.0](https://github.com/gruntwork-io/terraform-aws-security/releases/tag/v1.10.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/3/2026 | <a href="https://github.com/gruntwork-io/terraform-aws-security/releases/tag/v1.10.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * LIB-6177 - feat(private-s3-bucket): make the public access block optional by @x-nightwing in https://github.com/gruntwork-io/terraform-aws-security/pull/931


**Full Changelog**: https://github.com/gruntwork-io/terraform-aws-security/compare/v1.9.0...v1.10.0

</div>



## terraform-aws-service-catalog


### [v2.27.1](https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.27.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/21/2026 | Modules affected: data-stores | <a href="https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.27.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Updates `backup_service_role_name` logic in `modules/data-store/rds` to use coalesce instead of a self-reference, preserving functionality while fixing a Terrascan infinite loop so the check can be re-enabled (no functional change)


</div>


### [v2.27.0](https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.27.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/15/2026 | Modules affected: services | <a href="https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.27.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- feat(asg-service): output target group ARNs and names



</div>


### [v2.26.0](https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.26.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/15/2026 | <a href="https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.26.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * feat: bump vpc-flow-logs, load-balancer-access-logs, openvpn-server and static-assets, expose create_public_access_block by @x-nightwing in https://github.com/gruntwork-io/terraform-aws-service-catalog/pull/2444


**Full Changelog**: https://github.com/gruntwork-io/terraform-aws-service-catalog/compare/v2.25.0...v2.26.0

</div>


### [v2.25.0](https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.25.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/12/2026 | Modules affected: base, data-stores, landingzone, mgmt | <a href="https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.25.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- feat: bump terraform-aws-security to v1.11.0, expose create_public_access_block




</div>


### [v2.24.0](https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.24.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/11/2026 | Modules affected: mgmt, networking, services | <a href="https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.24.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Updates terraform-aws-ci, terraform-aws-lambda, terraform-aws-messaging, and terraform-aws-static-assets modules to latest versions in affected modules




</div>


### [v2.22.2](https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.22.2)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/3/2026 | <a href="https://github.com/gruntwork-io/terraform-aws-service-catalog/releases/tag/v2.22.2">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  * fix(eks-workers): cap AL2023 prefix-mode max pods at 110/250 by @kkrav3ts in https://github.com/gruntwork-io/terraform-aws-service-catalog/pull/2436
* add cloud_init_parts for boot-time config by @odgrim in https://github.com/gruntwork-io/terraform-aws-service-catalog/pull/2437
* fix(tailscale-subnet-router): make the v1 AMI build pass by @odgrim in https://github.com/gruntwork-io/terraform-aws-service-catalog/pull/2438


**Full Changelog**: https://github.com/gruntwork-io/terraform-aws-service-catalog/compare/v2.23.0...v2.22.2

</div>



## terraform-aws-static-assets


### [v1.3.2](https://github.com/gruntwork-io/terraform-aws-static-assets/releases/tag/v1.3.2)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/4/2026 | Modules affected: s3-cloudfront, s3-static-website | <a href="https://github.com/gruntwork-io/terraform-aws-static-assets/releases/tag/v1.3.2">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  
- feat: make S3 public access blocks optional






</div>



## terraform-aws-vpc


### [v0.31.1](https://github.com/gruntwork-io/terraform-aws-vpc/releases/tag/v0.31.1)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/12/2026 | Modules affected: vpc-flow-logs | <a href="https://github.com/gruntwork-io/terraform-aws-vpc/releases/tag/v0.31.1">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- feat(vpc-flow-logs): bump private-s3-bucket to v1.11.0, expose create_public_access_block






</div>


### [v0.31.0](https://github.com/gruntwork-io/terraform-aws-vpc/releases/tag/v0.31.0)

<p style={{marginTop: "-20px", marginBottom: "10px"}}>
  <small>Published: 12/1/2026 | Modules affected: vpc-interface-endpoint | <a href="https://github.com/gruntwork-io/terraform-aws-vpc/releases/tag/v0.31.0">Release notes</a></small>
</p>

<div style={{"overflow":"hidden","textOverflow":"ellipsis","display":"-webkit-box","WebkitLineClamp":10,"lineClamp":10,"WebkitBoxOrient":"vertical"}}>

  

- Added endpoint for aps-workspaces



</div>

<!-- ##DOCS-SOURCER-START
{
  "sourcePlugin": "releases",
  "hash": "d0ddef8400a79b54610f12f4f44c3c86"
}
##DOCS-SOURCER-END -->
