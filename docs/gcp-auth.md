# GCP Authentication For GitHub Actions

Use Workload Identity Federation so GitHub Actions can authenticate to GCP without storing service account keys.

## Required Repository Variables

Set these in GitHub repository variables:

- `GCP_PROJECT_ID`: target GCP project ID for the starter `gcp/dev` environment.
- `GCP_WORKLOAD_IDENTITY_PROVIDER`: full Workload Identity Provider resource name.
- `GCP_TERRAFORM_SERVICE_ACCOUNT`: service account email used by Terraform.
- `TF_BACKEND_BUCKET`: GCS bucket name for Terraform state.

## Backend

Create a GCS bucket for remote state and give the Terraform service account permissions to read and write objects in that bucket.

The workflows pass backend config dynamically:

```text
bucket = TF_BACKEND_BUCKET
prefix = infra/<cloud>/<environment>
```

## Service Account Permissions

Start with the narrowest roles your modules need. For the starter GCP network module, the service account needs permissions to manage Compute Network resources in the target project.

Common starting roles for a sandbox project:

- `roles/compute.networkAdmin`
- `roles/storage.objectAdmin` on the state bucket

Tighten these before using the setup for production.
