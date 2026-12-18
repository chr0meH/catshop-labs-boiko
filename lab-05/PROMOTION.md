# Promotion: one image, two environments

## The digest

`sha256:30d163c879bb4b76f5933e9486a86c998bbe2f7c8901867826f02c338950b05e`

Built once by the `build` job, resolved once by the `resolve` job, and handed to both deploy jobs as `TF_VAR_image`. Neither deploy job builds or pulls by tag.

## The two deployments (from the Environments page)

- integration: https://grizik.tech/chr0meH/integration/ (history: https://github.com/chr0meH/catshop-labs-boiko/deployments/integration)
- prod: https://grizik.tech/chr0meH/prod/ (history: https://github.com/chr0meH/catshop-labs-boiko/deployments/prod)

## The run that put them there

https://github.com/chr0meH/catshop-labs-boiko/actions/runs/50319675898

## Checked

- `/integration/version` and `/prod/version` both report the digest above, built from commit `2c35fa5e82f427492edd5832307a7f2e6f7a9102`
- `/integration/ready` reports config `66a933cfc5975f41`, `/prod/ready` reports `18b48f2d90f32970`
