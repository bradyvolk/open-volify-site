# open-volify-site infrastructure

Static hosting for open-volify.org: one S3 bucket, one CloudFront distribution. No backend, no CI/CD — deploys are manual via `../deploy.sh`.

## First-time setup

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform apply
```

Leave `domain_name` and `acm_certificate_arn` unset for the first apply — verify the site on the CloudFront default domain before pointing the real domain at it.

## Deploying after infra exists

```bash
export S3_BUCKET_NAME=$(terraform output -raw s3_bucket_name)
export CLOUDFRONT_DISTRIBUTION_ID=$(terraform output -raw cloudfront_distribution_id)
cd ..
./deploy.sh
```
