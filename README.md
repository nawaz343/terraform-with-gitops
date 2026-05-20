# Terraform GitOps Starter

This repository is a Terraform GitOps foundation for managing cloud infrastructure through pull requests.

The layout is cloud-aware so you can add AWS, Azure, or another provider later without reworking the workflow model. The first implemented target is GCP.

## Structure

```text
infra/
  live/
    gcp/
      dev/
        backend.hcl.example
        main.tf
        outputs.tf
        terraform.tfvars.example
        variables.tf
  modules/
    gcp/
      network/
        main.tf
        outputs.tf
        variables.tf
docs/
  gitops.md
  gcp-auth.md
.github/
  workflows/
    terraform-apply.yml
    terraform-plan.yml
```

## GitOps Flow

1. Open a pull request with Terraform changes.
2. GitHub Actions runs `terraform fmt`, `terraform init`, `terraform validate`, and `terraform plan`.
3. Review the plan in the PR before merging.
4. Merge to `main` to apply the approved state.

## First GCP Environment

Copy the examples and fill in your values:

```powershell
Copy-Item infra/live/gcp/dev/backend.hcl.example infra/live/gcp/dev/backend.hcl
Copy-Item infra/live/gcp/dev/terraform.tfvars.example infra/live/gcp/dev/terraform.tfvars
```

Local plan:

```powershell
terraform -chdir=infra/live/gcp/dev init -backend-config=backend.hcl
terraform -chdir=infra/live/gcp/dev plan
```

GitHub Actions expects these repository variables:

- `GCP_PROJECT_ID`
- `GCP_WORKLOAD_IDENTITY_PROVIDER`
- `GCP_TERRAFORM_SERVICE_ACCOUNT`
- `TF_BACKEND_BUCKET`

See [docs/gcp-auth.md](docs/gcp-auth.md) for setup details.
