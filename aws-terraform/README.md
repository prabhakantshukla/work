# AWS Terraform Project

Infrastructure as Code for AWS (`ap-south-2`), managed with Terraform and remote S3 state (native S3 locking via `use_lockfile = true`).

## Structure

- `aws-terraform/` — main AWS infrastructure; state stored in `s3://tfstate-324352301813-ap-south-2/root/terraform.tfstate`.
- `aws-terraform/bootstrap/` — one-time local stack that manages the S3 state bucket, dedicated `terraform-user` IAM user, and GitHub Actions OIDC IAM role. Its `terraform.tfstate` stays local and is ignored by Git.
- `.github/workflows/terraform.yml` — GitHub Actions workflow for `plan`, `apply`, and `destroy` targeting `aws-terraform/`.

## Running Locally

```powershell
cd aws-terraform
$env:AWS_PROFILE = "terraform-user"
terraform init
terraform plan
terraform apply
terraform destroy
```

## Running from GitHub Actions

1. Add the repository variable **`AWS_ROLE_ARN`** under **Settings → Secrets and variables → Actions → Variables**, set to:
   `arn:aws:iam::324352301813:role/automation/github-actions-terraform`
2. Open the **Actions** tab → **Terraform** → **Run workflow** (on branch `main`):
   - Choose **`plan`** to preview changes.
   - Choose **`apply`** to create/update infrastructure.
   - Choose **`destroy`** and type **`DESTROY`** in `confirm_destroy` to delete all root infrastructure.

## Security Notes

- Never commit `*.tfstate`, `*.tfstate.*`, or `*.tfvars` files (already covered by `.gitignore`).
- Do not run `terraform destroy` inside `bootstrap/` unless you intentionally want to remove the state bucket (protected by `prevent_destroy = true`), IAM user, and GitHub Actions OIDC role.
