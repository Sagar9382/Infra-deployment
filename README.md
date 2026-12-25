# Azure Terraform deployment

This repository provisions Azure resources in dev, QA, and prod with Terraform.
The Azure Pipelines definition validates all three environments and, on `main`,
deploys them in order: dev, QA, then prod.

## Azure DevOps setup

1. Import or push this repository to Azure Repos and create a pipeline that uses
   `azure-pipelines.yml`. The pipeline uses `TerraformInstaller@1`; install the
   Terraform extension for Azure DevOps if that task is not available.
2. Create an Azure Resource Manager service connection and authorize the
   pipeline to use it. Add a pipeline variable named
   `azureServiceConnection` with the service connection's name.
3. Add a secret pipeline variable named `vmAdminPasswords`. Its value must be
   a JSON object with passwords for both VM keys, for example
   `{"frontend_vm":"<secret>","backend_vm":"<secret>"}`. Use strong, distinct
   values and do not commit them to the repository.
4. Create Azure DevOps environments named `terraform-dev`, `terraform-qa`, and
   `terraform-prod`. Configure approval/check policies on at least
   `terraform-prod` (and QA if required) so deployments cannot proceed without
   the intended review.
5. Ensure the service connection identity can manage the resources in the
   target subscription and has the `Storage Blob Data Contributor` role on the
   remote-state container. The configured backend must already exist:
   resource group `rg-state`, storage account `storagestate`, and container
   `containerstate`. The state keys are environment-specific.
6. For Azure Repos pull requests, add this pipeline as a build validation
   branch policy on `main`; validation runs on pushes to `main`.

The pipeline uses Azure CLI authentication for Terraform and Azure AD
authentication for the remote state. The validation stage skips the remote
backend and does not need Azure credentials.

## Local validation

From the repository root, run:

```shell
terraform fmt -check -recursive
```

Then run `terraform init` and `terraform validate` in each `Environment/dev`,
`Environment/qa`, and `Environment/prod` directory. Initializing those
environments requires the configured remote-state backend.