# arkwarden-e2e-fixture

**Test fixture. Not a real system. Contains no secrets.**

A public repository used to run ArkWarden's GitHub Actions end to end. `main.tf` is deliberately
insecure AWS and Azure Terraform (copied from `arkwarden-refactor/fixtures/terraform-critical-multicloud`,
ground truth in `expected.json`). Nothing here is ever applied.

| Workflow | What it exercises |
|---|---|
| `.github/workflows/arkwarden-scan.yml` | The find-issues workflow exactly as ArkWarden Cloud generates it: ArkWarden Scan, then ArkWarden Blastmap, which sends the map to ArkWarden Cloud (public repository, so it is free). `blastmap.arch.json` is the architecture file it reads. |
| `.github/workflows/refactor-free-model.yml` | ArkWarden Refactor with no model key on a public, unconnected repository (free hosted model fallback), run by hand with `workflow_dispatch`. |
| `.github/workflows/refactor-review-connected.yml` | The shipped review of a pull request, connected to ArkWarden Cloud without a token secret, with the free hosted model. |
| `.github/workflows/refactor-apply.yml` | The shipped `@arkwarden apply` workflow, which commits a review's proven suggestions. |

No model keys, no cloud credentials and no repository secrets are used.
