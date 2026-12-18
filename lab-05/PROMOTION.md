# Promotion: one image, two environments

## The digest

`<<sha256:... from the "resolve the digest" job summary>>`

Built once by the `build` job, resolved once by the `resolve` job, and handed to
both deploy jobs as `TF_VAR_image`. Neither deploy job builds or pulls by tag.

## The two deployments (from the Environments page)

- integration: <<link to the integration deployment>>
- prod: <<link to the prod deployment>>

## The run that put them there

<<link to the workflow run>>

## Checked

- `/integration/version` and `/prod/version` both report the digest above
- `/integration/ready` and `/prod/ready` report different config hashes
